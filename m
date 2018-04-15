From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add option to build with gtk support
Date: Sun, 15 Apr 2018 21:54:34 +0000
Message-ID: <38930.c381441100@nixpkgs.nixlore.dev>
In-Reply-To: <38930@nixpkgs.nixlore.dev>
References: <38930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38930#issuecomment-381441100
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to enable `gtk3` support by default except for `qemu_xen`. This way no additional variants need to be added to `top-level/all-packages.nix`.
