From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding undetected screen resolution is broken in nixos-unstable
Date: Thu, 06 Jul 2017 11:56:07 +0000
Message-ID: <27168.c313375292@nixpkgs.nixlore.dev>
In-Reply-To: <27168@nixpkgs.nixlore.dev>
References: <27168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27168#issuecomment-313375292
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah you could try this, however, if possible I would stick to modesetting. 

You could try the following:
Use amdgpu.audio=0 as kernel parameter (Source: https://wiki.archlinux.org/index.php/AMDGPU)
