From: "tiramiseb" <tiramiseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL.so missing in the mesa-drivers package
Date: Sun, 06 May 2018 11:08:57 +0000
Message-ID: <40001.c386871492@nixpkgs.nixlore.dev>
In-Reply-To: <40001@nixpkgs.nixlore.dev>
References: <40001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40001#issuecomment-386871492
X-GitHub-Login: tiramiseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, `libGL.so` is missing in all new occurrences of `/nix/store/*mesa-noglu*/lib` (version 17.3.8, from nixos-unstable), whereas it is present in all occurrences of version 17.3.6, from nixos-18.03.
