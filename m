From: "ilyaGotfryd" <ilyaGotfryd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building open-vm-tools fails with error: Deprecated pre-processor symbol [-Werror]
Date: Tue, 22 Oct 2019 20:21:26 +0000
Message-ID: <71311.c545136779@nixpkgs.nixlore.dev>
In-Reply-To: <71311@nixpkgs.nixlore.dev>
References: <71311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71311#issuecomment-545136779
X-GitHub-Login: ilyaGotfryd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/open-vm-tools/default.nix
Needs version updated from `10.3.10` to `11.0.1` and hash modified based on that.
Is there a way to create an overlay for that or patch to the NixOS package is the only way?
