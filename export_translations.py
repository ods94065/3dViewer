#!/usr/bin/env python3
import logging
import os
import re
import sys

import tools.build.cache
import tools.build.config
import tools.build.context
import tools.build.site
import tools.build.xmltoolbox

logging.basicConfig(level=logging.INFO, stream=sys.stdout, format='%(levelname)s: %(message)s')
log = logging.getLogger('export_translations')

config = tools.build.config.loadConfigFromFile('build_config.xml')
config.verbose = True
tools.build.config.resolveToolLocations(config)
cache = tools.build.cache.XMLDocumentCache()
toolbox = tools.build.xmltoolbox.XMLToolbox(config)
ctx = tools.build.context.Context(config=config, toolbox=toolbox, cache=cache)
stylesheet = os.path.join(config.stylesheetdir, 'page2xliff.xsl')
xml_ext = re.compile(r'.xml$')

for page in tools.build.site.getPages(ctx):
    src = os.path.join(config.builddir, page)
    dest = os.path.join(config.builddir, xml_ext.sub('.xliff', page))
    params = {'lang': 'ar', 'fileId': page}
    try:
        log.info('Exporting translations: %s -> %s', src, dest)
        toolbox.transform(stylesheet=stylesheet, src=src, dest=dest, params=params)
    except Exception as e:
        log.exception('Failed to export translations for %s', page)
