From: "jcf" <jcf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: can't install mu
Date: Mon, 14 Dec 2015 23:42:59 +0000
Message-ID: <11723.c164595996@nixpkgs.nixlore.dev>
In-Reply-To: <11723@nixpkgs.nixlore.dev>
References: <11723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11723#issuecomment-164595996
X-GitHub-Login: jcf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing the latest version of `nix` from the git repo now.

```
nix-env -f release.nix -iA build.x86_64-darwin --option build-use-chroot false
```
