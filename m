From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_cc-wrapper:_use_64=E2=80=90bit_file_and_time_ty?= =?utf-8?q?pes_on_32=E2=80=90bit_platforms?=
Date: Sun, 27 Dec 2026 21:04:09 +0000
Message-ID: <578642.c8130424708@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642#issuecomment-8130424708
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227210409.Fnb2exFMmkugxs2I4qo6UwKth3teBEzMrPB_cyFg2pY@z>

OK so, with the current HEAD of this branch, I can build `steam`, all of `driversi686Linux`, `pkgsi686Linux.pipewire`, `pkgsi686Linux.mangohud` and `pkgsi686Linux.gamescope-wsi`, which should _hopefully_ cover most things people actually care about. The first commit still needs proper documentation, and the last commit needs to be dropped and the entire stack retargeted onto staging, but I'm going to leave it like this for hopefully a bit more testing.
