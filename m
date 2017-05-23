From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable hydra jobs for some of the darwin only packages
Date: Tue, 23 May 2017 19:15:41 +0000
Message-ID: <25930.c303503053@nixpkgs.nixlore.dev>
In-Reply-To: <25930@nixpkgs.nixlore.dev>
References: <25930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25930#issuecomment-303503053
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should change the fallback for no meta in release-lib to include all of supported systems

Most packages without meta are probably not very well maintained. I think making people put these in is probably good in pushing people to think about other platforms than their own.
