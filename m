From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crazy idea: run ShellCheck on scripts, mkDerivation, runCommand, etc.
Date: Mon, 15 Apr 2024 18:55:32 +0000
Message-ID: <21166.c2057596669@nixpkgs.nixlore.dev>
In-Reply-To: <21166@nixpkgs.nixlore.dev>
References: <21166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21166#issuecomment-2057596669
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed it would be nice to be able to disable it without mass rebuilds. I don't know if that's possible.

Content-addressed derivations should help a lot for the subset of Nixpkgs that's actually reproducible. For FODs, we could rely on impure environment variables to enable/disable.
