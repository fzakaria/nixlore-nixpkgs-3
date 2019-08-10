From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginx: expose generated config and allow nginx reloads
Date: Sat, 10 Aug 2019 18:39:31 +0000
Message-ID: <57429.c520170982@nixpkgs.nixlore.dev>
In-Reply-To: <57429@nixpkgs.nixlore.dev>
References: <57429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57429#issuecomment-520170982
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased this branch on top of master, and test from https://github.com/NixOS/nixpkgs/pull/48337 stopped working. I'm still investigating into "why". Looks like nginx restart is different from SIGHUP with respect to caching.
