From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My `/nix/var/nix/gcroots/profiles` symlinks to `/mnt/nixos/nix/var/nix/profiles` instead of just `/nix/var/nix/profiles`
Date: Mon, 25 Nov 2024 18:52:42 +0000
Message-ID: <73812.c2498794963@nixpkgs.nixlore.dev>
In-Reply-To: <73812@nixpkgs.nixlore.dev>
References: <73812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73812#issuecomment-2498794963
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this is still a problem in NixOS 24.05.

In an Azure image I generated:

```
/nix/var/nix/gcroots/profiles -> /build/root/nix/var/nix/profiles
```
