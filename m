From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: Make vulkan library path absolute for >= 435.
Date: Sat, 28 Sep 2019 11:02:25 +0000
Message-ID: <69820.c536176927@nixpkgs.nixlore.dev>
In-Reply-To: <69820@nixpkgs.nixlore.dev>
References: <69820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69820#issuecomment-536176927
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be something like https://github.com/NixOS/nixpkgs/pull/66601/commits/031b069cb7a74bf4e49b997ebc7b6c5b70d94229, since `libGLX_nvidia` will end up with a path with `$out/lib` twice.
