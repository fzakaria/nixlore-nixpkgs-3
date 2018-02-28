From: "bbc2" <bbc2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fish prints error on startup
Date: Wed, 28 Feb 2018 20:53:55 +0000
Message-ID: <30645.c369379124@nixpkgs.nixlore.dev>
In-Reply-To: <30645@nixpkgs.nixlore.dev>
References: <30645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30645#issuecomment-369379124
X-GitHub-Login: bbc2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I SSH into my recently installed NixOS, I get:

```
set: Tried to change the read-only variable “_”
Welcome to fish, the friendly interactive shell
```

Could this issue have been reintroduced?

Subsequent invocations of fish are fine (like with `fish` or `sudo -s`).

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.84, NixOS, 17.09.3094.211309626af (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3094.211309626af"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
