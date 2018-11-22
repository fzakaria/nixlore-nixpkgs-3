From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: set slurmd KillMode and add extraConfigPaths
Date: Thu, 22 Nov 2018 12:04:46 +0000
Message-ID: <50862.c441009829@nixpkgs.nixlore.dev>
In-Reply-To: <50862@nixpkgs.nixlore.dev>
References: <50862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50862#issuecomment-441009829
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a timing issue now. The test passes just fine locally.
@GrahamcOfBorg build nixosTests.slurm
