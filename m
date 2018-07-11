From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing WiFi driver while installing NixOS 16.03 on my Mac Mini 7,1
Date: Wed, 11 Jul 2018 18:45:41 +0000
Message-ID: <15162.c404271876@nixpkgs.nixlore.dev>
In-Reply-To: <15162@nixpkgs.nixlore.dev>
References: <15162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15162#issuecomment-404271876
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that commit would work.  It's `linuxPackages.broadcom_sta` &ndash; a kernel module, not a firmware per se.  EDIT: the link above looks right and was tested https://github.com/rasendubi/nixpkgs/commit/d135ae91b5
