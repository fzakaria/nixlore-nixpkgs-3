From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rabbit MQ management UI is not accessing when running with nixos 17.09 + docker 17.09
Date: Mon, 06 Nov 2017 20:03:03 +0000
Message-ID: <30289.c342269105@nixpkgs.nixlore.dev>
In-Reply-To: <30289@nixpkgs.nixlore.dev>
References: <30289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30289#issuecomment-342269105
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try running it with my nixpkgs/pr/docker I linked above. I have reverted to using skopeo.

Please disregard my last comment. The test pass. You are absolutely right, it seems completely weird that it does work in QEMU but does not in real NixOS setup. I also ran your test with/without skopeo - didn't change a thing.
