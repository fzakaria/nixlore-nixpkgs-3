From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-mpd: init at 1.1.0
Date: Sun, 29 Sep 2019 01:22:20 +0000
Message-ID: <69877.c536238180@nixpkgs.nixlore.dev>
In-Reply-To: <69877@nixpkgs.nixlore.dev>
References: <69877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69877#issuecomment-536238180
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure where your git-fu is right now, but for squashing I would do:
```
git reset HEAD~6 #dump everything into unstaged
git add  maintainers/maintainer-list.nix
git commit -m "maintainers: add jakestanger"
git add pkgs/
git commit -m "rofi-mpd: init at 1.1.0"
git push jakestanger rofi-mpd --force
```
see more info on contributing guideliness [here](https://nixos.org/nixpkgs/manual/#submitting-changes-hotfixing-pull-requests)
