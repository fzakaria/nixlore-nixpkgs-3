From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg freezes on nixos unstable
Date: Thu, 20 Feb 2020 16:27:00 +0000
Message-ID: <80639.c589166996@nixpkgs.nixlore.dev>
In-Reply-To: <80639@nixpkgs.nixlore.dev>
References: <80639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80639#issuecomment-589166996
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be unrelated, but some Intel GPUs have relatively frequent issues with 5.4 kernels.  If it seems so, I'd recommend switching e.g. back to 4.19 in those cases.  EDIT: cross-link with more discussion: https://github.com/NixOS/nixpkgs/pull/78713
