From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Wed, 06 Sep 2017 20:37:02 +0000
Message-ID: <24711.c327605645@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-327605645
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tilpner thanks for providing the finishing touches!

@dermetfan that seems a whole lot more complex than necessary? If you have the same issue, i.e. the kernel locking up when the GPU is disabled while X starts, then what @tilpner wrote (just telling bbswitch to power the GPU on) should be sufficient.
