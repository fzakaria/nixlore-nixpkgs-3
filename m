From: "tcpip4000" <tcpip4000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: django error
Date: Mon, 30 Jun 2014 02:25:00 +0000
Message-ID: <3139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3139
X-GitHub-Login: tcpip4000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for your response

When I do this this command, another error shows up:

django15:[ertech@sun:~/src/myproj]$ ./manage.py runserver
Traceback (most recent call last):
File "/nix/store/zifyk2dnph7a207dhmh4rdlw4x422alj-python2.7-Django-1.5.6/lib/python2.7/site-packages/django/conf/project_template/.manage.py-wrapped", line 10, in
execute_from_command_line(sys.argv)
File "/nix/store/zifyk2dnph7a207dhmh4rdlw4x422alj-python2.7-Django-1.5.6/lib/python2.7/site-packages/django/core/management/init.py", line 453, in execute_from_command_line
utility.execute()
File "/nix/store/zifyk2dnph7a207dhmh4rdlw4x422alj-python2.7-Django-1.5.6/lib/python2.7/site-packages/django/core/management/init.py", line 392, in execute
self.fetch_command(subcommand).run_from_argv(self.argv)
File "/nix/store/zifyk2dnph7a207dhmh4rdlw4x422alj-python2.7-Django-1.5.6/lib/python2.7/site-packages/django/core/management/init.py", line 263, in fetch_command
app_name = get_commands()[subcommand]
File "/nix/store/zifyk2dnph7a207dhmh4rdlw4x422alj-python2.7-Django-1.5.6/lib/python2.7/site-packages/django/core/management/init.py", line 109, in get_commands
apps = settings.INSTALLED_APPS
File "/nix/store/zifyk2dnph7a207dhmh4rdlw4x422alj-python2.7-Django-1.5.6/lib/python2.7/site-packages/django/conf/init.py", line 53, in getattr
self.setup(name)
File "/nix/store/zifyk2dnph7a207dhmh4rdlw4x422alj-python2.7-Django-1.5.6/lib/python2.7/site-packages/django/conf/__init_.py", line 48, in setup
self.wrapped = Settings(settings_module)
File "/nix/store/zifyk2dnph7a207dhmh4rdlw4x422alj-python2.7-Django-1.5.6/lib/python2.7/site-packages/django/conf/__init.py", line 134, in init
raise ImportError("Could not import settings '%s' (Is it on sys.path?): %s" % (self.SETTINGS_MODULE, e))
ImportError: Could not import settings '{{ project_name }}.settings' (Is it on sys.path?): No module named {{ project_name }}.settings

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3139
