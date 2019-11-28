From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Thu, 28 Nov 2019 21:51:51 +0000
Message-ID: <74242.c559608759@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#issuecomment-559608759
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



>> Nemo seems to be producing a derivation with all files being stored in $out/$out (/nix/store/hash-nemo/nix/store/hash-nemo)

>> Clueless as to why that happens. Any ideas?

>> Also still can't get cinnamon-control-center to find network manager during configure.

> This is likely because of #74242 (comment).

Ok, fixed. The cinnamon-control-center issue seems to not be affected by DESTDIR
