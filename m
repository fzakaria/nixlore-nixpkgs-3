From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get navi10 (RX 5700 XT) amdgpu working
Date: Tue, 24 Sep 2019 18:06:59 +0000
Message-ID: <68809.c534679408@nixpkgs.nixlore.dev>
In-Reply-To: <68809@nixpkgs.nixlore.dev>
References: <68809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68809#issuecomment-534679408
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah so `xf86-video-amdgpu-git` was most likely not needed, and `libdrm-git`, but I updated them just in case. the thing that fixed x11 for me was llvm9 for mesa-19.2
