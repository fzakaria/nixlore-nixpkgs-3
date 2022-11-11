From: "mfenniak" <mfenniak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager: '/usr/libexec/qemu-bridge-helper' is not a suitable bridge helper
Date: Fri, 11 Nov 2022 17:49:24 +0000
Message-ID: <34972.c1311991368@nixpkgs.nixlore.dev>
In-Reply-To: <34972@nixpkgs.nixlore.dev>
References: <34972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34972#issuecomment-1311991368
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be fixed by the already-merged #187211, which I assume should be in upcoming NixOS 22.11.  It's working for me on unstable.
