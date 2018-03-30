From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: 4.5 -> 4.5.2
Date: Fri, 30 Mar 2018 08:42:15 +0000
Message-ID: <37219.c377479383@nixpkgs.nixlore.dev>
In-Reply-To: <37219@nixpkgs.nixlore.dev>
References: <37219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37219#issuecomment-377479383
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

macOS build is often broken but sometimes succeeds: https://hydra.nixos.org/job/nixpkgs/staging/mercurial.x86_64-darwin

This specific build timed out on configd: `building of '/nix/store/yc8sdvyaxhs2djaad0p94614dk3rwwna-configd-osx-10.8.5.drv' timed out after 1800 seconds`
