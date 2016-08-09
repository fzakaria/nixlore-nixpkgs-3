From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Expose nixos-tools (nixos-{generate-config, install, option, rebuild}) into nixpkgs
Date: Tue, 09 Aug 2016 19:47:23 +0000
Message-ID: <17616.c238669211@nixpkgs.nixlore.dev>
In-Reply-To: <17616@nixpkgs.nixlore.dev>
References: <17616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17616#issuecomment-238669211
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code in `nixos/modules/installer/cd-dvd/system-tarball-pc-*` seems to have rotten at this point (multiple refs to kernel 3.4 which don't work anymore).

Unsure how to use `nixos/modules/installer/cd-dvd/system-tarball`.
