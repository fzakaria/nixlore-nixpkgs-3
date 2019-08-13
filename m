From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon service: Ensure `ssh` is on PATH. Fixes #46038.
Date: Tue, 13 Aug 2019 03:51:25 +0000
Message-ID: <46041.c520678389@nixpkgs.nixlore.dev>
In-Reply-To: <46041@nixpkgs.nixlore.dev>
References: <46041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46041#issuecomment-520678389
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should the wiki be updated to reflect the merged status of this PR?
https://nixos.wiki/wiki/Distributed_build#Note

> Because of bug #46038, you need to set nix.distributedBuilds = true; in configuration.nix even if you are triggering a distributed build via the command line.
