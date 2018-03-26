From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Cross-platform "unixtools"
Date: Mon, 26 Mar 2018 08:16:38 +0000
Message-ID: <37840.c376083077@nixpkgs.nixlore.dev>
In-Reply-To: <37840@nixpkgs.nixlore.dev>
References: <37840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37840#issuecomment-376083077
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it is better to have a `unixtools` derivation that includes _only_ the tools provided on all supported platforms? Debugging macOS builds without access to macOS is annoying, so a package explicitly intended to be a compatibility layer should probably aim to behave in the same way everywhere.
