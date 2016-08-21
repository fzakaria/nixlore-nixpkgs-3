From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please add xf86-video-amdgpu
Date: Sun, 21 Aug 2016 10:06:02 +0000
Message-ID: <17682.c241248968@nixpkgs.nixlore.dev>
In-Reply-To: <17682@nixpkgs.nixlore.dev>
References: <17682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17682#issuecomment-241248968
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made amdgpu blacklist radeon automatically b4821ece. @corngood: is that kernel option override required or generally useful? We do have `amdgpu.ko` in the default nixos kernels.
