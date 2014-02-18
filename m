From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Added makeSymlinks function
Date: Tue, 18 Feb 2014 17:23:00 +0000
Message-ID: <1772.c35409105@nixpkgs.nixlore.dev>
In-Reply-To: <1772@nixpkgs.nixlore.dev>
References: <1772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1772#issuecomment-35409105
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have `buildEnv`, `linkFarm` in `pkgs/build-support/trivial-builders.nix`, and `xorg.lnDir`, all of which seem to do roughly the same thing, i.e. create a symlinked copy of some other place. Don't these tools suffice for your purposes?
