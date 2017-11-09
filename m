From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Qt 5: revert 5.9.2; remove build temporary directory
Date: Thu, 09 Nov 2017 21:41:58 +0000
Message-ID: <31357.c343300774@nixpkgs.nixlore.dev>
In-Reply-To: <31357@nixpkgs.nixlore.dev>
References: <31357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31357#issuecomment-343300774
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Replacing "type -p" with "command -v" makes it POSIX sh compatible, and thus it should work in dash.

Thanks for the tip!

> At least one of the patches for 5.6 didn't make it into the corresponding uber-patch, namely for ICU 59, without which it currently doesn't build (cc #31443).

Ugh, this must have gone fubar when I merged master in; it certainly was building when I tested.
