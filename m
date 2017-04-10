From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List of all supported video drivers?
Date: Mon, 10 Apr 2017 17:00:55 +0000
Message-ID: <24801.c293012876@nixpkgs.nixlore.dev>
In-Reply-To: <24801@nixpkgs.nixlore.dev>
References: <24801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24801#issuecomment-293012876
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, probably now I understand. `amdgpu` is free version, and `amdgpu-pro` is proprietary. I don't know how `"amdgpu"` string affects the system, but I suppose it is related to [this list of drivers](https://github.com/NixOS/nixpkgs/blob/7286dfebbb405362c8ab8fdaa9868c27a9a3a81c/pkgs/servers/x11/xorg/tarballs-7.7.list#L122-L169)
