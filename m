From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: set slurmd KillMode and add extraConfigPaths
Date: Sun, 09 Dec 2018 12:40:06 +0000
Message-ID: <50862.c445534610@nixpkgs.nixlore.dev>
In-Reply-To: <50862@nixpkgs.nixlore.dev>
References: <50862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50862#issuecomment-445534610
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like some weird timing issue. The test runs just fine locally. Let's see if waiting for the TCP port to appear helps.
