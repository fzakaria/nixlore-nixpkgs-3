From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Netpbm: CVE-2005-2471 not treated
Date: Sat, 22 Feb 2020 17:00:03 +0000
Message-ID: <75153.c589975878@nixpkgs.nixlore.dev>
In-Reply-To: <75153@nixpkgs.nixlore.dev>
References: <75153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75153#issuecomment-589975878
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, fixed.

I think the substitution warnings should be fatal by default, but that's a more general issue (and a "breaking" change).
