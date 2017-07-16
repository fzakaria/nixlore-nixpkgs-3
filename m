From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome: Fix the issue `Using the 'memory' GSettings backend issue`
Date: Sun, 16 Jul 2017 21:59:47 +0000
Message-ID: <26113.c315640317@nixpkgs.nixlore.dev>
In-Reply-To: <26113@nixpkgs.nixlore.dev>
References: <26113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26113#issuecomment-315640317
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc Something like

```bash
cd nixpkgs
git remote add midchildan git@github.com:midchildan/nixpkgs.git
git fetch midchildan
git checkout midchildan/fix-gnome
sudo nixos-rebuild switch -I nixpkgs=.
```
