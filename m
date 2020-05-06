From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: 6.5.4 -> 6.6.0
Date: Wed, 06 May 2020 12:48:27 +0000
Message-ID: <86893.c624628628@nixpkgs.nixlore.dev>
In-Reply-To: <86893@nixpkgs.nixlore.dev>
References: <86893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86893#issuecomment-624628628
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @drewrisinger what is the output of `nix-info -m`?

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-91-generic, Ubuntu, 18.04.4 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(NAME): `"artiq-full, nixpkgs-19.09.2477.a7ceb2536ab"`
 - nixpkgs: `/home/NAME/.nix-defexpr/channels/nixpkgs`
```

Note: ARTIQ full is https://nixbld.m-labs.hk/jobset/artiq/full
