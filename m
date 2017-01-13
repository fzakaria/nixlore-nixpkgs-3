From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evil regex in pkgs/build-support/fetchurl/write-mirror-list.sh
Date: Fri, 13 Jan 2017 18:08:11 +0000
Message-ID: <8561.c272506036@nixpkgs.nixlore.dev>
In-Reply-To: <8561@nixpkgs.nixlore.dev>
References: <8561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8561#issuecomment-272506036
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: it doesn't rebuild anything, thanks to `fetchurl` producing fix-output derivations.
