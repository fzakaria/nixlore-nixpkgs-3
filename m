From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go_1_11: init at 1.11 and set as default
Date: Sun, 26 Aug 2018 16:29:16 +0000
Message-ID: <45630.c416051038@nixpkgs.nixlore.dev>
In-Reply-To: <45630@nixpkgs.nixlore.dev>
References: <45630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45630#issuecomment-416051038
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45630&attempt_id=fa15c73f-508b-4942-8de3-104aa6568709)

Attempted: docker, kubernetes

Partial log (click to expand)
```
shrinking /nix/store/2p9fxs80k431vgfb98461snlf9nlxh2y-docker-18.06.1-ce/libexec/docker/dockerd
shrinking /nix/store/2p9fxs80k431vgfb98461snlf9nlxh2y-docker-18.06.1-ce/libexec/docker/docker
patching script interpreter paths in /nix/store/2p9fxs80k431vgfb98461snlf9nlxh2y-docker-18.06.1-ce
checking for references to /build in /nix/store/2p9fxs80k431vgfb98461snlf9nlxh2y-docker-18.06.1-ce...
shrinking RPATHs of ELF executables and libraries in /nix/store/cvpcb43waakdb7w79mkngraagsybdsfb-docker-18.06.1-ce-man
gzipping man pages under /nix/store/cvpcb43waakdb7w79mkngraagsybdsfb-docker-18.06.1-ce-man/share/man/
patching script interpreter paths in /nix/store/cvpcb43waakdb7w79mkngraagsybdsfb-docker-18.06.1-ce-man
checking for references to /build in /nix/store/cvpcb43waakdb7w79mkngraagsybdsfb-docker-18.06.1-ce-man...
/nix/store/2p9fxs80k431vgfb98461snlf9nlxh2y-docker-18.06.1-ce
/nix/store/aji0748l754ippz1nms1f2k4mlnsp5r5-kubernetes-1.10.5
```
