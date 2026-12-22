From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prusa-slicer 2.8: segfault on startup
Date: Tue, 22 Dec 2026 12:33:11 +0000
Message-ID: <347719.c7951005494@nixpkgs.nixlore.dev>
In-Reply-To: <347719@nixpkgs.nixlore.dev>
References: <347719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347719#issuecomment-7951005494
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to close this as it has been stale for a long time and it's not a problem I'm able to reproduce. I also think the segfault mentioned in the original report is unrelated to the one in the later comment, just from looking at the stack traces.

If folk come across this, I'd suggest raising a new bug report. Ideally that'd come with a repro that can be run in a fresh virtual machine to make digging into the problem easier.
