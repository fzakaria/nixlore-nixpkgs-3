From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Brightnessctl
Date: Sat, 16 Jun 2018 13:13:49 +0000
Message-ID: <42101.c397811544@nixpkgs.nixlore.dev>
In-Reply-To: <42101@nixpkgs.nixlore.dev>
References: <42101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42101#issuecomment-397811544
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So you can fix this :)

```
git remote add upstream https://github.com/nixos/nixpkgs.git
git fetch upstream
git checkout upstream/master
git checkout -b fixed-brightnessctl
git cherry-pick ad5b7924569c492a482e33587751c9438a6e10b3
```

and now your fixed-brightnessctl branch should be what you're looking for.
