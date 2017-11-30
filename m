From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux 4.14 breakage tracking issue
Date: Thu, 30 Nov 2017 09:04:05 +0000
Message-ID: <31640.c348125179@nixpkgs.nixlore.dev>
In-Reply-To: <31640@nixpkgs.nixlore.dev>
References: <31640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31640#issuecomment-348125179
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yellowgh0st: right, patching `nvidia_uvm_lite.c` it's not done yet, but curiously it builds with 4.14 without patching it.  I hope I will look into it soon.  `nixos-unstable` doesn't yet contain the nvidia driver patches, but everything else should be there already.
