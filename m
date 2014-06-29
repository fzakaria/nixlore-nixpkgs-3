From: "tcpip4000" <tcpip4000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: django project error
Date: Sun, 29 Jun 2014 23:14:36 +0000
Message-ID: <3134.c47482197@nixpkgs.nixlore.dev>
In-Reply-To: <3134@nixpkgs.nixlore.dev>
References: <3134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3134#issuecomment-47482197
X-GitHub-Login: tcpip4000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for your response

When I do this this command, another error shows up:

django15:[ertech@sun:~/src/myproj]$ ./manage.py runserver
Traceback (most recent call last):
  File "/nix/store/zifyk2dnph7a207dhmh4rdlw4x422alj-python2.7-Django-1.5.6/lib/python2.7/site-packages/django/conf/project_template/.manage.py-wrapped", line 10, in <module>
    execute_from_command_line(sys.argv)
  File "/nix/store/zifyk2dnph7a207dhmh4rdlw4x422alj-python2.7-Django-1.5.6/lib/python2.7/site-packages/django/core/management/**init**.py", line 453, in execute_from_command_line
    utility.execute()
  File "/nix/store/zifyk2dnph7a207dhmh4rdlw4x422alj-python2.7-Django-1.5.6/lib/python2.7/site-packages/django/core/management/**init**.py", line 392, in execute
    self.fetch_command(subcommand).run_from_argv(self.argv)
  File "/nix/store/zifyk2dnph7a207dhmh4rdlw4x422alj-python2.7-Django-1.5.6/lib/python2.7/site-packages/django/core/management/**init**.py", line 263, in fetch_command
    app_name = get_commands()[subcommand]
  File "/nix/store/zifyk2dnph7a207dhmh4rdlw4x422alj-python2.7-Django-1.5.6/lib/python2.7/site-packages/django/core/management/**init**.py", line 109, in get_commands
    apps = settings.INSTALLED_APPS
  File "/nix/store/zifyk2dnph7a207dhmh4rdlw4x422alj-python2.7-Django-1.5.6/lib/python2.7/site-packages/django/conf/**init**.py", line 53, in **getattr**
    self._setup(name)
  File "/nix/store/zifyk2dnph7a207dhmh4rdlw4x422alj-python2.7-Django-1.5.6/lib/python2.7/site-packages/django/conf/__init__.py", line 48, in _setup
    self._wrapped = Settings(settings_module)
  File "/nix/store/zifyk2dnph7a207dhmh4rdlw4x422alj-python2.7-Django-1.5.6/lib/python2.7/site-packages/django/conf/__init__.py", line 134, in **init**
    raise ImportError("Could not import settings '%s' (Is it on sys.path?): %s" % (self.SETTINGS_MODULE, e))
ImportError: Could not import settings '{{ project_name }}.settings' (Is it on sys.path?): No module named {{ project_name }}.settings
