From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to easily upgrade NixOS from <=17.09 to 18.09
Date: Sun, 09 Sep 2018 18:27:01 +0000
Message-ID: <46387.c419735024@nixpkgs.nixlore.dev>
In-Reply-To: <46387@nixpkgs.nixlore.dev>
References: <46387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46387#issuecomment-419735024
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just booted up a 17.03 VM and ran:

```
$ nixos-rebuild boot -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/nixos-18.03.tar.gz
```

And it worked just fine. I believe it evaluated the `nix` package from the 18.03 nixpkgs and used that to evaluate the system configuration.
