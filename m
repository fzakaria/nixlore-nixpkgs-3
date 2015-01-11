From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils fails to build with assertion failures in check phase
Date: Sun, 11 Jan 2015 14:39:16 +0000
Message-ID: <5652.c69496590@nixpkgs.nixlore.dev>
In-Reply-To: <5652@nixpkgs.nixlore.dev>
References: <5652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5652#issuecomment-69496590
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's good to apply patches to fix/avoid filesystem-dependent tests. Recently I also encountered some test problems with btrfs (about holey files IIRC).
