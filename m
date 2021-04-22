From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lektor: JavaScript files (and maybe other "static" files) missing
Date: Thu, 22 Apr 2021 20:12:19 +0000
Message-ID: <85476.c825153332@nixpkgs.nixlore.dev>
In-Reply-To: <85476@nixpkgs.nixlore.dev>
References: <85476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85476#issuecomment-825153332
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reproduction instructions still lead to the same result with `/nix/store/5gjz7b8k9vf3wz4q9wjqk90cgfg6wbfl-python3.8-lektor-3.1.3/bin/lektor`, so this bug report is still valid.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.29, NixOS, 21.05pre283367.0a5f5bab0e0 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre283367.0a5f5bab0e0, nixos-unstable-21.03pre257780.e9158eca70a"`
 - channels(das-g): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
