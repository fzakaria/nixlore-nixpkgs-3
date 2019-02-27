From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between btrfs-progs and dosfstools, prevents nixos-rebuild
Date: Wed, 27 Feb 2019 01:56:25 +0000
Message-ID: <56432.c467691855@nixpkgs.nixlore.dev>
In-Reply-To: <56432@nixpkgs.nixlore.dev>
References: <56432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56432#issuecomment-467691855
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that, the revert should have gotten (or will get) rid of the error and I fixed this bug in the PR. Thanks for your report!
Someone should also revert the commit in the 19.03 branch so other people don't get the same unwelcome surprise.
