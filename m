From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.qc71_laptop: install module through modules_install
Date: Fri, 27 Nov 2026 23:52:16 +0000
Message-ID: <588440.c7230470782@nixpkgs.nixlore.dev>
In-Reply-To: <588440@nixpkgs.nixlore.dev>
References: <588440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588440#issuecomment-7230470782
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127235216.yo5PB5MvUIg3oFwemwRa2S58NMtI327lJGcrIRWdV8I@z>

With the new 6.1.193 kernel the module is still failing to build.

Since in theory it should be very easy with NixOS to switch from 6.1 LTS to 6.6, 6.12 or 6.18 LTS and the fact the module isn't maintained upstream, would we mark this module as broken for 6.1?

As 6.1 and 6.6 have will be EOL in 2027-12, should users of this module be encourage to move to a newer LTS kernel (6.12 & 6.18 will be EOL in 2028-12)?
