From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 18.09: Stable nvidia drivers not compatible with RTX 2070
Date: Wed, 20 Mar 2019 20:13:33 +0000
Message-ID: <51768.c475009459@nixpkgs.nixlore.dev>
In-Reply-To: <51768@nixpkgs.nixlore.dev>
References: <51768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51768#issuecomment-475009459
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The attribute should be `stable_418` [1] in master. Though I guess a name like `stable_41x` would be better for cases like this.

[1] https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/nvidia-x11/default.nix#L24
