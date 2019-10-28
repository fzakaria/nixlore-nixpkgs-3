From: "helinko" <helinko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 6.2.2 -> 6.2.3
Date: Mon, 28 Oct 2019 09:57:00 +0000
Message-ID: <71512.c546873519@nixpkgs.nixlore.dev>
In-Reply-To: <71512@nixpkgs.nixlore.dev>
References: <71512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71512#issuecomment-546873519
X-GitHub-Login: helinko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has the binary changed after this? I'm getting a hash mismatch on nixos-unstable:

```
hash mismatch in fixed-output derivation '/nix/store/5fpygq6z6nlwn16icsdir50acbp2nx3d-dbeaver-ce-6.2.3-linux.gtk.x86_64.tar.gz':
  wanted: sha256:1v4sllzvaz4fj8s14ddzw11wczlghbdppv8fl5jg6xglg687sgaj
  got:    sha256:0kkfk7j5dqmwzal64qhk8m2qf6cw6xqgqx1s8v2kx0500lw9d39l
cannot build derivation '/nix/store/5yyzl2kb2s92c6b19ngphwkj3dfjm6b6-dbeaver-ce-6.2.3.drv': 1 dependencies couldn't be built
