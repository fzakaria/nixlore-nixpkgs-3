From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't update nixos to latest nixos-unstable (at least gdm doesn't start)
Date: Wed, 01 Jun 2016 13:43:11 +0000
Message-ID: <15824.c222996075@nixpkgs.nixlore.dev>
In-Reply-To: <15824@nixpkgs.nixlore.dev>
References: <15824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15824#issuecomment-222996075
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the impression the problem was in my `configuration.nix`. I will investigate but I confirm the commit seems to work now:

```
$ nixos-version 
16.09.git.2661511 (Flounder)
```
