From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Wed, 14 Mar 2018 14:39:57 +0000
Message-ID: <36893.c373044779@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-373044779
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36893&attempt_id=e320d6e9-14b1-4ac0-b440-d6a2c331c603)

Attempted: atk

Partial log (click to expand)
```
  "_libintl_dgettext", referenced from:
      _atk_role_get_localized_name in atkobject.c.o
      _atk_value_type_get_localized_name in atkvalue.c.o
  "_libintl_setlocale", referenced from:
      _atk_object_real_get_object_locale in atkobject.c.o
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.
builder for '/nix/store/misngyh0b51p9rx835lp3k5f83z1ic09-atk-2.28.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/misngyh0b51p9rx835lp3k5f83z1ic09-atk-2.28.1.drv' failed
```
