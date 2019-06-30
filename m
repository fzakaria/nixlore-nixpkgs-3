From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_7,8: disable libpfm on aarch64
Date: Sun, 30 Jun 2019 07:36:37 +0000
Message-ID: <63928.r256062077@nixpkgs.nixlore.dev>
In-Reply-To: <63928@nixpkgs.nixlore.dev>
References: <63928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63928#pullrequestreview-256062077
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I originally imagined just disabling PFM tests and not the whole support, but it sounds good &ndash; let's move more complex action to those who need PFM on aarch64 (if that ever happens).  Builds on the community machine.

The [default llvm](https://hydra.nixos.org/build/95454941) didn't build on Hydra for master, so this should mass-rebuild only failed jobs.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
