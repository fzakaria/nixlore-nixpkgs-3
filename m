From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 2.6.3 -> 2.7.1
Date: Thu, 09 Jul 2015 10:11:10 +0000
Message-ID: <8712.c119898301@nixpkgs.nixlore.dev>
In-Reply-To: <8712@nixpkgs.nixlore.dev>
References: <8712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8712#issuecomment-119898301
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the `--pure` parameter only makes difference in `nix-shell` (that's a symlink to the same executable which changes behavior based on what it's called like). `nix-build` should always be pure.
