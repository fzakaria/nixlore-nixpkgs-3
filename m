From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psmisc: 23.2 -> 23.3
Date: Fri, 29 Nov 2019 17:12:12 +0000
Message-ID: <74570.r324811186@nixpkgs.nixlore.dev>
In-Reply-To: <74570@nixpkgs.nixlore.dev>
References: <74570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74570#pullrequestreview-324811186
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and runs properly

Result of `nix-review pr 74570` [1](https://github.com/Mic92/nix-review)

  1 package are marked as broken and were skipped:
- myserver (python37Packages.syncthing-gtk ,python38Packages.syncthing-gtk ,python27Packages.syncthing-gtk ,unixtools.killall)

  2 package failed to build:
- hylafaxplus (python37Packages.syncthing-gtk ,python38Packages.syncthing-gtk ,python27Packages.syncthing-gtk ,unixtools.killall)
  - lutris (python37Packages.syncthing-gtk ,python38Packages.syncthing-gtk ,python27Packages.syncthing-gtk ,unixtools.killall)

  10 package were build:
- ipmiview (python37Packages.syncthing-gtk ,python38Packages.syncthing-gtk ,python27Packages.syncthing-gtk ,unixtools.killall)
  - killall (python37Packages.syncthing-gtk ,python38Packages.syncthing-gtk ,python27Packages.syncthing-gtk ,unixtools.killall)
  - lutris-free (python37Packages.syncthing-gtk ,python38Packages.syncthing-gtk ,python27Packages.syncthing-gtk ,unixtools.killall)
  - lutris-unwrapped (python37Packages.syncthing-gtk ,python38Packages.syncthing-gtk ,python27Packages.syncthing-gtk ,unixtools.killall)
  - psmisc (python37Packages.syncthing-gtk ,python38Packages.syncthing-gtk ,python27Packages.syncthing-gtk ,unixtools.killall)
  - syncthing-gtk (python37Packages.syncthing-gtk ,python38Packages.syncthing-gtk ,python27Packages.syncthing-gtk ,unixtools.killall)
  - tmpwatch (python37Packages.syncthing-gtk ,python38Packages.syncthing-gtk ,python27Packages.syncthing-gtk ,unixtools.killall)
  - x2goserver (python37Packages.syncthing-gtk ,python38Packages.syncthing-gtk ,python27Packages.syncthing-gtk ,unixtools.killall)
  - xfstests (python37Packages.syncthing-gtk ,python38Packages.syncthing-gtk ,python27Packages.syncthing-gtk ,unixtools.killall)
  - zoneminder (python37Packages.syncthing-gtk ,python38Packages.syncthing-gtk ,python27Packages.syncthing-gtk ,unixtools.killall)

---

Failures are unrelated:
* hylafaxplus already failing on Hydra (libtiff version mismatch)
* lutris failed for me only because a proxy blocked access to repo.steampowered.com

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
