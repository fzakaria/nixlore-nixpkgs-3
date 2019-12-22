From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newsboat broken in single-user mode
Date: Sun, 22 Dec 2019 15:18:21 +0000
Message-ID: <60845.c568271913@nixpkgs.nixlore.dev>
In-Reply-To: <60845@nixpkgs.nixlore.dev>
References: <60845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60845#issuecomment-568271913
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same thing happens on [hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.newsboat.x86_64-linux). The build does occasionally succeed (but rarely). It always succeeds locally for me. Sandboxing is enabled.

May be related to https://github.com/NixOS/nixpkgs/issues/20950.
