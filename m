From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gradio: disable some more flaky tests
Date: Mon, 28 Dec 2026 11:59:49 +0000
Message-ID: <608304.c8149501855@nixpkgs.nixlore.dev>
In-Reply-To: <608304@nixpkgs.nixlore.dev>
References: <608304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608304#issuecomment-8149501855
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could patch ffmpeg for gradio alone, or fix it treewide. The latter requires staging.

I lean towards considering this upstream issue out of scope for gradio distribution and merge this PR.

CC ffmpeg maintainers: @Atemu @emilazy @jopejoe1
Up to you whether you want to pull in the patch or wait for the next release :+1:
