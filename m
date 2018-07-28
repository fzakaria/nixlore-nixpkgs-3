From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use nix-env from a user account
Date: Sat, 28 Jul 2018 10:25:34 +0000
Message-ID: <5713.c408597841@nixpkgs.nixlore.dev>
In-Reply-To: <5713@nixpkgs.nixlore.dev>
References: <5713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5713#issuecomment-408597841
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: Hmm, I had nix installed by default as root via nix-env. Removing it fixed that.

Experiencing the same, upgraded to 18.03 and nix-env doesn't work until I set NIX_REMOTE. Somehow the default profile didn't get a v2 nix

 ```
lrwxrwxrwx 1 root root 66 Jan  1  1970 /nix/var/nix/profiles/default/bin/nix-env -> /nix/store/hb61in5qxb0a0nfkf9hqa0449vg1lkc5-nix-1.11.8/bin/nix-env
```
