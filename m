From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: language package management tooling missing hashes
Date: Tue, 23 Jul 2019 16:27:45 +0000
Message-ID: <65275.c514284798@nixpkgs.nixlore.dev>
In-Reply-To: <65275@nixpkgs.nixlore.dev>
References: <65275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65275#issuecomment-514284798
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue then becomes that you have to put generated nix files in git, and these can be very large. Do you have any ideas how this could be solved? I had some ideas about using git lfs or some content addressable storage, like ipfs.
