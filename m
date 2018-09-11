From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Tue, 11 Sep 2018 08:49:07 +0000
Message-ID: <38698.c420197516@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#issuecomment-420197516
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's better, unless there's something that's urgent (e.g. security fixes).  You just merge to the staging branch.  

Everything is manual.  Someone chooses some version of staging to stabilize &ndash; merges it to `staging-next` to stop inflow of other large changes, then repeatedly regressions are fixed (if any) and then it's merged to master.  We recently added that intermediate step https://github.com/NixOS/rfcs/pull/26 (not merged yet :)
