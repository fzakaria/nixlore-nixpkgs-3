From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: 1.5.1 -> 1.5.2
Date: Sun, 06 Dec 2015 13:02:33 +0000
Message-ID: <11498.c162313846@nixpkgs.nixlore.dev>
In-Reply-To: <11498@nixpkgs.nixlore.dev>
References: <11498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11498#issuecomment-162313846
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CI error seem to be related to a permission issue when installing systemd:

`/nix/store/zzj4664wj266mnd8a1l21ggw21g4x2ya-coreutils-8.24/bin/mkdir: cannot create directory '/nix/store/yvrvr09nm3pdbb3zbv4mip7f71xmzwbf-systemd-227/lib/systemd/system': Permission denied`
