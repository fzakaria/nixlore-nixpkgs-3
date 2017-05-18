From: "a4d442663580" <a4d442663580@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventstore 3.5.0 -> 3.9.4
Date: Thu, 18 May 2017 00:40:39 +0000
Message-ID: <25816.c302269033@nixpkgs.nixlore.dev>
In-Reply-To: <25816@nixpkgs.nixlore.dev>
References: <25816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25816#issuecomment-302269033
X-GitHub-Login: a4d442663580
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(@paullucas, the err is because `fetchFromGithub` afterward strips the repo (.git, ...) to make it deterministic (see https://github.com/NixOS/nixpkgs/blob/afec912d81e08339868e0e1e84234e6ed7f6b3fd/pkgs/build-support/fetchgit/nix-prefetch-git#L237) yet on the other hand build.sh depends on the git-related files)
