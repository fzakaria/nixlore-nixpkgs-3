From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding undetected screen resolution is broken in nixos-unstable
Date: Thu, 06 Jul 2017 12:29:39 +0000
Message-ID: <27168.c313382074@nixpkgs.nixlore.dev>
In-Reply-To: <27168@nixpkgs.nixlore.dev>
References: <27168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27168#issuecomment-313382074
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried both ``amdgpu.audio=0`` and ``nomodeset``.
Same result.

Not knowing any better, I also tried a refresh rate of 30.
My monitor went black and the OSD told me it prefers 1920*1080 @ 60fps, so the question of my native resolution is also settled.
