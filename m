From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] np2kai: 0.86rev22-unstable-2026-02-08 -> 0.86rev22-unstable-2026-09-05, drop gtk2
Date: Sat, 19 Dec 2026 20:39:25 +0000
Message-ID: <581823.c7874331879@nixpkgs.nixlore.dev>
In-Reply-To: <581823@nixpkgs.nixlore.dev>
References: <581823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581823#issuecomment-7874331879
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel free to open one I guess? AZO234 is rarely around though. I asked them about potentially hidden LLM usage 6 months ago and they have yet to reply. I have no interest in further interacting with them.

The original Neko Project II it's very obviously built on is at: https://amethyst.yui.ne.jp/svn/pc98/np2/trunk/

There are also merges of changes from NP21/W every once in a while: https://simk98.github.io/np21w/

Further licensing notes from the latter, as it obscures these things less:

- `/wab/tgui9680*` is from PCem, GPL-2.0-or-later from what I can tell
- `/i386c/ia32/instructions/fpu/softfloat` is John R. Hauser's SoftFloat library, which the Linux kernel had to drop because its indemnification clause is incompatible with GPL-2.0-Only
