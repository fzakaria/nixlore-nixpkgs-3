From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes eval issues in hydra by setting AArch64 as limited support
Date: Tue, 25 Dec 2018 17:51:50 +0000
Message-ID: <52721.c449865427@nixpkgs.nixlore.dev>
In-Reply-To: <52721@nixpkgs.nixlore.dev>
References: <52721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52721#issuecomment-449865427
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 * [iso_minimal_new_kernel](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.iso_minimal_new_kernel.x86_64-linux) fails too.

Maybe we need to do the same thing, stick to "current LTS" for the blocker SD image (which soon should be 4.19 anyway) and also provide a non-blocking sd_image_new_kernel.
