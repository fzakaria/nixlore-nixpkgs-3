From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.django_2_1: 2.1.2 -> 2.1.3
Date: Fri, 09 Nov 2018 08:33:47 +0000
Message-ID: <50000.c437287577@nixpkgs.nixlore.dev>
In-Reply-To: <50000@nixpkgs.nixlore.dev>
References: <50000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50000#issuecomment-437287577
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50000&attempt_id=4da5624d-39c7-4830-be83-2b4238809c12)

Attempted: python36Packages.django_2_1

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w64z3nwdwyd069r1vn0wm74plg7wahps-python3.6-Django-2.1.3/lib  /nix/store/w64z3nwdwyd069r1vn0wm74plg7wahps-python3.6-Django-2.1.3/bin
patching script interpreter paths in /nix/store/w64z3nwdwyd069r1vn0wm74plg7wahps-python3.6-Django-2.1.3
/nix/store/w64z3nwdwyd069r1vn0wm74plg7wahps-python3.6-Django-2.1.3/lib/python3.6/site-packages/django/bin/django-admin.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python"
/nix/store/w64z3nwdwyd069r1vn0wm74plg7wahps-python3.6-Django-2.1.3/lib/python3.6/site-packages/django/conf/project_template/manage.py-tpl: interpreter directive changed from "/usr/bin/env python" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/w64z3nwdwyd069r1vn0wm74plg7wahps-python3.6-Django-2.1.3...
wrapping `/nix/store/w64z3nwdwyd069r1vn0wm74plg7wahps-python3.6-Django-2.1.3/bin/django-admin'...
wrapping `/nix/store/w64z3nwdwyd069r1vn0wm74plg7wahps-python3.6-Django-2.1.3/bin/django-admin.py'...
wrapping `/nix/store/w64z3nwdwyd069r1vn0wm74plg7wahps-python3.6-Django-2.1.3/bin/.django-admin.py-wrapped'...
wrapping `/nix/store/w64z3nwdwyd069r1vn0wm74plg7wahps-python3.6-Django-2.1.3/bin/.django-admin-wrapped'...
```
