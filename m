From: "lafka" <lafka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add support for bridged networks in `nixos-container`
Date: Mon, 19 Jan 2015 23:37:05 +0000
Message-ID: <5857.c70580151@nixpkgs.nixlore.dev>
In-Reply-To: <5857@nixpkgs.nixlore.dev>
References: <5857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5857#issuecomment-70580151
X-GitHub-Login: lafka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like https://github.com/lafka/nixpkgs/commit/0946b3c301ebda8303a408727204adf81fdb188b might do the trick, don't like the imperative way of configuring the container though. This adds `--bridge <iface>` and `--use-dhcp` options to `nixos-configuration create`

Code is only for illustration only, not tested (haven't learned how to patch packages yet)
