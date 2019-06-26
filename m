From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Don't set LD_LIBRARY_PATH for graphics drivers that don't need it.
Date: Wed, 26 Jun 2019 19:28:39 +0000
Message-ID: <61981.c506012950@nixpkgs.nixlore.dev>
In-Reply-To: <61981@nixpkgs.nixlore.dev>
References: <61981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61981#issuecomment-506012950
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now I tried various stuff just by unsetting the variable when running them.  There's this risk that older versions (that still require the variable) will stop working for people, but that sounds OK-ish, as it's a long time now IIRC and people can work around simply by setting the variable manually or finally updating.
