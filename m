From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS unstable fails to build warlock
Date: Sun, 07 May 2017 16:36:06 +0000
Message-ID: <25470.c299717993@nixpkgs.nixlore.dev>
In-Reply-To: <25470@nixpkgs.nixlore.dev>
References: <25470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25470#issuecomment-299717993
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-unstable
```
$ git fetch channels && git checkout channels/nixos-unstable && nix-build -A python.pkgs.warlock
HEAD is now at c5badb123a... Merge pull request #25482 from PierreR/master
/nix/store/7wfg41kzmvv5zgf2arcicf481pfnqngs-python2.7-warlock-1.2.0
```
