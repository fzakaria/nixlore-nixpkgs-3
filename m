From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quota: 4.03 -> 4.04
Date: Wed, 28 Feb 2018 03:31:06 +0000
Message-ID: <35986.c369109971@nixpkgs.nixlore.dev>
In-Reply-To: <35986@nixpkgs.nixlore.dev>
References: <35986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35986#issuecomment-369109971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35986&attempt_id=b5d8113a-8967-4cac-9f00-b0ea90b6701a)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2dvqb6wih2s8xn81rya6k41fkjlfykcr-quota-4.04-doc
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/2dvqb6wih2s8xn81rya6k41fkjlfykcr-quota-4.04-doc
checking for references to /tmp/nix-build-quota-4.04.drv-0 in /nix/store/2dvqb6wih2s8xn81rya6k41fkjlfykcr-quota-4.04-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/ky7n0gdkz3rkpa6wc27rxnlby4918pfl-quota-4.04-man
gzipping man pages under /nix/store/ky7n0gdkz3rkpa6wc27rxnlby4918pfl-quota-4.04-man/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/ky7n0gdkz3rkpa6wc27rxnlby4918pfl-quota-4.04-man
checking for references to /tmp/nix-build-quota-4.04.drv-0 in /nix/store/ky7n0gdkz3rkpa6wc27rxnlby4918pfl-quota-4.04-man...
/nix/store/0lz0a0vk7zzlqjry9xak94pckrfy77rd-quota-4.04
```
