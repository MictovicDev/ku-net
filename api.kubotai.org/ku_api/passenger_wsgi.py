import sys
import os
from pathlib import Path

project_home = '/home/kuboxaxz/public_html/api.kubotai.org/ku_api'
if project_home not in sys.path:
    sys.path.insert(0, project_home)

# Tell decouple where the .env file is
os.environ['ENV_FILE'] = str(Path(project_home) / ".env")  # optional, only if you read it manually

# Set settings module
os.environ['DJANGO_SETTINGS_MODULE'] = 'ku_net.settings.dev'

from django.core.wsgi import get_wsgi_application
application = get_wsgi_application()
