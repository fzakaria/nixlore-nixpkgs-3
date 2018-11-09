From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.django_2_1: 2.1.2 -> 2.1.3
Date: Fri, 09 Nov 2018 08:33:46 +0000
Message-ID: <50000.c437287574@nixpkgs.nixlore.dev>
In-Reply-To: <50000@nixpkgs.nixlore.dev>
References: <50000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50000#issuecomment-437287574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50000&attempt_id=16e337bc-f454-49ae-bb6e-29b2a71affdf)

Attempted: python36Packages.django_2_1

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gc7xasgs6wkhvhpmvc7p36gz7ssg1fd1-python3.6-Django-2.1.3/lib  /nix/store/gc7xasgs6wkhvhpmvc7p36gz7ssg1fd1-python3.6-Django-2.1.3/bin
patching script interpreter paths in /nix/store/gc7xasgs6wkhvhpmvc7p36gz7ssg1fd1-python3.6-Django-2.1.3
/nix/store/gc7xasgs6wkhvhpmvc7p36gz7ssg1fd1-python3.6-Django-2.1.3/lib/python3.6/site-packages/django/bin/django-admin.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/0mha803yql9q7b6h93m8940z3sjbhiy8-python3-3.6.6/bin/python"
/nix/store/gc7xasgs6wkhvhpmvc7p36gz7ssg1fd1-python3.6-Django-2.1.3/lib/python3.6/site-packages/django/conf/project_template/manage.py-tpl: interpreter directive changed from "/usr/bin/env python" to "/nix/store/0mha803yql9q7b6h93m8940z3sjbhiy8-python3-3.6.6/bin/python"
wrapping `/nix/store/gc7xasgs6wkhvhpmvc7p36gz7ssg1fd1-python3.6-Django-2.1.3/bin/django-admin'...
wrapping `/nix/store/gc7xasgs6wkhvhpmvc7p36gz7ssg1fd1-python3.6-Django-2.1.3/bin/django-admin.py'...
wrapping `/nix/store/gc7xasgs6wkhvhpmvc7p36gz7ssg1fd1-python3.6-Django-2.1.3/bin/.django-admin-wrapped'...
wrapping `/nix/store/gc7xasgs6wkhvhpmvc7p36gz7ssg1fd1-python3.6-Django-2.1.3/bin/.django-admin.py-wrapped'...
```
