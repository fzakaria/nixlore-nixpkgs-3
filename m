From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: 0.10.0 -> 0.11.0
Date: Wed, 20 Jul 2016 19:26:28 +0000
Message-ID: <17124.c234055125@nixpkgs.nixlore.dev>
In-Reply-To: <17124@nixpkgs.nixlore.dev>
References: <17124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17124#issuecomment-234055125
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed it to use `fetchFromGitHub` for sysdig.  I had to leave the `fetchurl` for `jq-prefix` because I actually need the `jq-1.5.tar.gz` file in order to not trigger the bundled jq download from sysdig.
