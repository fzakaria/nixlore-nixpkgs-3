From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pillow: 6.2.1 -> 7.1.2
Date: Fri, 10 Apr 2020 19:53:23 +0000
Message-ID: <77714.c612191172@nixpkgs.nixlore.dev>
In-Reply-To: <77714@nixpkgs.nixlore.dev>
References: <77714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77714#issuecomment-612191172
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to try bumping Pillow and running `nix review` with the needed changes (#84932) pulled in.

I suspect some packages might need to be locked to python3+, but I'll see what this initial run does, first.

Might not have too much time until finals are over, though I do plan on getting this merged.
