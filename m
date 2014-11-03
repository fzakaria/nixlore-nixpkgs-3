From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to Perl 5.20
Date: Mon, 03 Nov 2014 17:32:36 +0000
Message-ID: <4805.c61515234@nixpkgs.nixlore.dev>
In-Reply-To: <4805@nixpkgs.nixlore.dev>
References: <4805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4805#issuecomment-61515234
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if Hydra has the power to handle several stdenv rebuilds in time for the release? Why not first try all the mass-rebuild changes at once (they don't seem so dangerous and they're five at most).

I can test rebuilds locally myself, assuming I don't need to rebuild all nixpkgs (I can use ~20 threads).
