From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] KDE updates
Date: Thu, 17 Dec 2015 08:24:53 +0000
Message-ID: <11764.c165381821@nixpkgs.nixlore.dev>
In-Reply-To: <11764@nixpkgs.nixlore.dev>
References: <11764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11764#issuecomment-165381821
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel: the tarball is broken because of this, as `kf5_stable.kconfig` is no longer a package (it's a function) and e.g. `calamares` adds it into `buildInputs`. It seems like a mistake in kf.
