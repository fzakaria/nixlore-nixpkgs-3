From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GITK without rebuilding all of git.
Date: Fri, 08 May 2015 18:49:05 +0000
Message-ID: <7726.c100325499@nixpkgs.nixlore.dev>
In-Reply-To: <7726@nixpkgs.nixlore.dev>
References: <7726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7726#issuecomment-100325499
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, in hindsight looking at `pkgs/applications/version-management/git-and-tools/git/default.nix`, i guess git's build system will just decide based on whether tcl/tk is available?
