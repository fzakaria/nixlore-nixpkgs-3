From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Mon, 29 Oct 2018 15:48:07 +0000
Message-ID: <49228.c433962853@nixpkgs.nixlore.dev>
In-Reply-To: <49228@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#issuecomment-433962853
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full traceback:
```
 r2e[18166]: Traceback (most recent call last):
 r2e[18166]:   File "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/lib/python3.6/site.py", line 544, in <module>
 r2e[18166]:     main()
 r2e[18166]:   File "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/lib/python3.6/site.py", line 530, in main
 r2e[18166]:     known_paths = addusersitepackages(known_paths)
 r2e[18166]:   File "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/lib/python3.6/site.py", line 282, in addusersitepackages
 r2e[18166]:     user_site = getusersitepackages()
 r2e[18166]:   File "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/lib/python3.6/site.py", line 258, in getusersitepackages
 r2e[18166]:     user_base = getuserbase() # this will also set USER_BASE
 r2e[18166]:   File "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/lib/python3.6/site.py", line 248, in getuserbase
 r2e[18166]:     USER_BASE = get_config_var('userbase')
 r2e[18166]:   File "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/lib/python3.6/sysconfig.py", line 601, in get_config_var
 r2e[18166]:     return get_config_vars().get(name)
 r2e[18166]:   File "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/lib/python3.6/sysconfig.py", line 558, in get_config_vars
 r2e[18166]:     _CONFIG_VARS['userbase'] = _getuserbase()
 r2e[18166]:   File "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/lib/python3.6/sysconfig.py", line 205, in _getuserbase
 r2e[18166]:     return joinuser("~", ".local")
 r2e[18166]:   File "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/lib/python3.6/sysconfig.py", line 184, in joinuser
 r2e[18166]:     return os.path.expanduser(os.path.join(*args))
 r2e[18166]:   File "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/lib/python3.6/posixpath.py", line 249, in expanduser
 r2e[18166]:     userhome = pwd.getpwuid(os.getuid()).pw_dir
 r2e[18166]: KeyError: 'getpwuid(): uid not found: 65140'
```
