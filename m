From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] netsurf: 3.5 -> 3.8
Date: Wed, 03 Jul 2019 14:50:17 +0000
Message-ID: <54610.c508126516@nixpkgs.nixlore.dev>
In-Reply-To: <54610@nixpkgs.nixlore.dev>
References: <54610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54610#issuecomment-508126516
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the Netsurf mailing list, the last call for fixes to land in 3.9 is happening now. The version is expected to fix a lot of issues. [Including incompatibilities with newer versions of cURL](https://bugs.netsurf-browser.org/mantis/view.php?id=2663) which I encounter when running Netsurf using this PR. 

I have an environment with nix-shell for developing Netsurf and the build it produces seems to work with no issues. Maybe merge this and make a note to update to the 3.9 release soon or perhaps wait, since the release is not too far off. That said [feedback is requested](https://listmaster.pepperfish.net/pipermail/netsurf-users-netsurf-browser.org/2019-July/014409.html) against their CI builds.
