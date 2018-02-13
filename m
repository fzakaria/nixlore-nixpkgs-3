From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: set CONFIG_SHELL to /bin/sh, fix retained reference to bootstrap
Date: Tue, 13 Feb 2018 12:14:42 +0000
Message-ID: <34916.c365249737@nixpkgs.nixlore.dev>
In-Reply-To: <34916@nixpkgs.nixlore.dev>
References: <34916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34916#issuecomment-365249737
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, thanks.  1.12 might not be new enough, including corresponding NixOS changes made for 2.0 that move to using a busybox-based /bin/sh instead of a more complete bash.

(Although to be honest I don't quite follow how that change caused this exactly but it seems much too related to be a coincidence :)).

Can someone already running Nix 2.0 using NixOS master give this a go?
I'll see if I can't find a way to reproduce more confidently, maybe some NixOS VM magic?
