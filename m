From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit is non-deterministic when given leaveDotGit = true and fetchSubmodules = false
Date: Thu, 15 Jan 2015 01:39:34 +0000
Message-ID: <5777.c70026789@nixpkgs.nixlore.dev>
In-Reply-To: <5777@nixpkgs.nixlore.dev>
References: <5777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5777#issuecomment-70026789
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, `fetchgit` itself _is_ deterministic, despite `nix-prefetch-git` being _non_-deterministic (at least from the command line).

This is pretty curious.
