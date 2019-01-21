From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something happened to some part of font rendering on 17.09
Date: Mon, 21 Jan 2019 23:18:10 +0000
Message-ID: <31294.c456222640@nixpkgs.nixlore.dev>
In-Reply-To: <31294@nixpkgs.nixlore.dev>
References: <31294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31294#issuecomment-456222640
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was there any attempt at adding Iosevka Term, either in the same or a separate derivation yet? Just upgraded to unstable from 17.09 and fonts being completely wrong (due to missing the Term variant) led me to this issue.

For possibly similar reasons I ended up making an Iosevka Term specifically, having problems using it with my terminal emulator.  It's on my NUR repo: https://github.com/dtzWill/nur-packages , here: https://github.com/dtzWill/nur-packages/blob/master/pkgs/iosevka-term/default.nix .
