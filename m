From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2: 1.20.0 -> 1.21.0
Date: Thu, 07 Apr 2016 23:08:39 +0000
Message-ID: <14523.c207132553@nixpkgs.nixlore.dev>
In-Reply-To: <14523@nixpkgs.nixlore.dev>
References: <14523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14523#issuecomment-207132553
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See `maintainers/scripts/travis-nox-review-pr.sh`. but I'm inclined to trust sandboxed builds more than travis. If uget & aria both compile successfully for you under a sandboxed environment, then this is probably okay.
