From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf now refuses to edit read-only files (was: Citrix Receiver fails to install on 16.03)
Date: Mon, 11 Apr 2016 13:24:11 +0000
Message-ID: <14440.c208339805@nixpkgs.nixlore.dev>
In-Reply-To: <14440@nixpkgs.nixlore.dev>
References: <14440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14440#issuecomment-208339805
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to revert back to 15.09 once I encountered a couple errors, but today I tried 16.03 again, and my issue with Citrix Receiver is, in fact, solved. Thanks, folks.

I like the `--force` flag idea, personally, @obadz. In the interest of backwards compatibility, would it be possible to keep the previous behavior but print a deprecation warning when a read-only file is encountered? After a while could only modify read-only files with the `--force` flag.
