From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Black screen with amdgpu
Date: Tue, 23 Apr 2024 03:16:38 +0000
Message-ID: <54050.c2071331945@nixpkgs.nixlore.dev>
In-Reply-To: <54050@nixpkgs.nixlore.dev>
References: <54050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54050#issuecomment-2071331945
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given this is an issue around fresh new hardware *at the time*, and it's been over three years since the last update, I'll tentatively close this as resolved. Anyway this would have been a kernel-side thing to fix, and not specific to NixOS.

To the people originally involved: if any of you is still having this precise issue with the hardware listed previously, please say so, I will re-open.

To anyone else having similar issues: First, try the workarounds/solutions listed here (using the latest kernel package, using `nomodeset`). Then, please open a fresh new issue, detailing your particular circumstances. Feel free to cross-reference this issue at the same time.
