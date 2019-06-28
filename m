From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: refactor
Date: Fri, 28 Jun 2019 22:54:48 +0000
Message-ID: <60664.c506899588@nixpkgs.nixlore.dev>
In-Reply-To: <60664@nixpkgs.nixlore.dev>
References: <60664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60664#issuecomment-506899588
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated both repositories. Things seem to be functioning sanely. I'm still working on cleaning up rootedoverlay, but the main thing remaining for rootedoverlay is really just documentation and tests. The core functionality is there and it appears to work. It's purpose is to abstract out functionality for handling plugin sets.

The next step for the Ghidra stuff would probably (still) be a source build. I don't see how I could decrease the amount of code / simplify further without removing functionality.
