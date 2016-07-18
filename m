From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: don't use shell wrapper for env binary, this breaks shebangs
Date: Mon, 18 Jul 2016 06:59:02 +0000
Message-ID: <16733.c233247879@nixpkgs.nixlore.dev>
In-Reply-To: <16733@nixpkgs.nixlore.dev>
References: <16733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16733#issuecomment-233247879
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat do we want this in the linux stdenv, the darwin stdenv now uses symlinks
