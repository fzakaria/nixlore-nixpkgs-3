From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 20.03 highlights
Date: Mon, 02 Mar 2020 18:47:50 +0000
Message-ID: <79180.c593556740@nixpkgs.nixlore.dev>
In-Reply-To: <79180@nixpkgs.nixlore.dev>
References: <79180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79180#issuecomment-593556740
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I'd suggest to add something like this to the release notes:
> Linux kernel is updated to branch 5.4 by default (from 4.19). Users of Intel GPUs may prefer to explicitly set branch to 4.19 to avoid regressions for some hardware variants, including random freezes and power management issues. See https://github.com/NixOS/nixpkgs/pull/78713 for more details.
