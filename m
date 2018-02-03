From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: Avoid patchShebangs in the darwin build
Date: Sat, 03 Feb 2018 10:05:44 +0000
Message-ID: <33084.c362795274@nixpkgs.nixlore.dev>
In-Reply-To: <33084@nixpkgs.nixlore.dev>
References: <33084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33084#issuecomment-362795274
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, patchShebangs _should_ be fixed now, but Hydra won't confirm fixing the libvirt issue on Darwin, due to [missing libintl in a dependency](https://hydra.nixos.org/build/68311134).
