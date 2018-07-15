From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dwarf-fortress: Refactor, round 2: let the user pick which version of the lazy pack to install
Date: Sun, 15 Jul 2018 00:21:44 +0000
Message-ID: <43470.c405058402@nixpkgs.nixlore.dev>
In-Reply-To: <43470@nixpkgs.nixlore.dev>
References: <43470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43470#issuecomment-405058402
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like dfhack isn't working correctly because the wrapper's postBuild is never running. Any reason for this?
