From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brave and Chromium unresponsive : possibly graphical issue
Date: Fri, 26 Jul 2019 09:24:08 +0000
Message-ID: <63968.c515377687@nixpkgs.nixlore.dev>
In-Reply-To: <63968@nixpkgs.nixlore.dev>
References: <63968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63968#issuecomment-515377687
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem...

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.10, NixOS, 19.09pre186460.c4fec1c6314 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre186460.c4fec1c6314"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Unfortunately I also have no idea how to debug this

It not only happens with chromium but also chromium-based apps like spotify
