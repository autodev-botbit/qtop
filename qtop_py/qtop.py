At the start of the file, add:
import logging
logging.basicConfig(filename='qtop_debug.log', level=logging.DEBUG)

Then modify the batch system plugin loading section to log the detected scheduler and configuration.