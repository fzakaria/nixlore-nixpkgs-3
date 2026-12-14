From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_xanmod_latest.kernel: `mtime` is not preserved so `KBUILD_BUILD_TIMESTAMP` gets a default value of Jan 1, 1980
Date: Mon, 14 Dec 2026 19:44:10 +0000
Message-ID: <599982.c7711677090@nixpkgs.nixlore.dev>
In-Reply-To: <599982@nixpkgs.nixlore.dev>
References: <599982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599982#issuecomment-7711677090
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say this is working as intended.

You could add a timestamp manually of course but it's very likely not worth the effort of maintaining said timestamp.

If you don't have an actual use-case for this, I'm inclined to close as WONTFIX.
