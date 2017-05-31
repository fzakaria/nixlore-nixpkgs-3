From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia proprietary legacy driver 304 fails on nixos-rebuild
Date: Wed, 31 May 2017 12:38:44 +0000
Message-ID: <26250.c305175445@nixpkgs.nixlore.dev>
In-Reply-To: <26250@nixpkgs.nixlore.dev>
References: <26250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26250#issuecomment-305175445
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    [root@nixos:/var/log]# ls -la /run/opengl-driver/lib
    lrwxrwxrwx 1 root root 77 Jan  1  1970 /run/opengl-driver/lib -> /nix/store/06bjsizxz1l0qk6ii66d39y82qp49agj-nvidia-x11-304.135-4.9.29-bin/lib

(github keeps timing out on me)

EDIT: yeah, it's 32bit - should've mentioned that from the start
