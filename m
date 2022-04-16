From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] nixos/systemd-boot: boot counting and automatic fallback
Date: Sat, 16 Apr 2022 21:55:54 +0000
Message-ID: <84204.c1100760914@nixpkgs.nixlore.dev>
In-Reply-To: <84204@nixpkgs.nixlore.dev>
References: <84204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84204#issuecomment-1100760914
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Man this has been on my TODO list for so long, apologies for not taking it the last 20% and trying to get it merged.  I now have a concrete need for this feature so I intend to work on this soon (on the order of weeks).  If anyone gets to it before I do: I know we'll at least need to (1) Resolve any conflicts and ensure the feature still works (2) Figure out a solution to @cole-h 's issue of how to handle boot entries if we turn the feature off and on, and (3) Write some documentation/release notes for the feature.  This is very likely too late to make it into 22.05, but it'd be nice to get it merged into master for the release after that.
