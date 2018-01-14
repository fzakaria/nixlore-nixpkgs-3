From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport: init at v2.4.0
Date: Sun, 14 Jan 2018 19:49:54 +0000
Message-ID: <33853.r88692374@nixpkgs.nixlore.dev>
In-Reply-To: <33853@nixpkgs.nixlore.dev>
References: <33853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33853#pullrequestreview-88692374
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I didn't really reviewed your PR yet since I think you should try to use go2nix V2 branch. This version of go2nix uses Gopkg.lock file which is available in teleport, so you should be able to generate `deps.nix` file.
