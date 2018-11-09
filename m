From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.django_2_1: 2.1.2 -> 2.1.3
Date: Fri, 09 Nov 2018 08:33:58 +0000
Message-ID: <50000.c437287626@nixpkgs.nixlore.dev>
In-Reply-To: <50000@nixpkgs.nixlore.dev>
References: <50000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50000#issuecomment-437287626
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50000&attempt_id=979c422c-ae39-4407-b77b-4e7e51ec5c7a)

Attempted: python36Packages.django_2_1

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/22ywx2wynshv2ywjl5mrdqm0xsk3hbz4-python3.6-Django-2.1.3/lib  /nix/store/22ywx2wynshv2ywjl5mrdqm0xsk3hbz4-python3.6-Django-2.1.3/bin
patching script interpreter paths in /nix/store/22ywx2wynshv2ywjl5mrdqm0xsk3hbz4-python3.6-Django-2.1.3
/nix/store/22ywx2wynshv2ywjl5mrdqm0xsk3hbz4-python3.6-Django-2.1.3/lib/python3.6/site-packages/django/bin/django-admin.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python"
/nix/store/22ywx2wynshv2ywjl5mrdqm0xsk3hbz4-python3.6-Django-2.1.3/lib/python3.6/site-packages/django/conf/project_template/manage.py-tpl: interpreter directive changed from "/usr/bin/env python" to "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/22ywx2wynshv2ywjl5mrdqm0xsk3hbz4-python3.6-Django-2.1.3...
wrapping `/nix/store/22ywx2wynshv2ywjl5mrdqm0xsk3hbz4-python3.6-Django-2.1.3/bin/django-admin'...
wrapping `/nix/store/22ywx2wynshv2ywjl5mrdqm0xsk3hbz4-python3.6-Django-2.1.3/bin/django-admin.py'...
wrapping `/nix/store/22ywx2wynshv2ywjl5mrdqm0xsk3hbz4-python3.6-Django-2.1.3/bin/.django-admin-wrapped'...
wrapping `/nix/store/22ywx2wynshv2ywjl5mrdqm0xsk3hbz4-python3.6-Django-2.1.3/bin/.django-admin.py-wrapped'...
/nix/store/22ywx2wynshv2ywjl5mrdqm0xsk3hbz4-python3.6-Django-2.1.3
```
