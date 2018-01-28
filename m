From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: 4.0.6 -> 4.0.8 (fixes CVE-2017-15120)
Date: Sun, 28 Jan 2018 17:32:02 +0000
Message-ID: <32565.c361080127@nixpkgs.nixlore.dev>
In-Reply-To: <32565@nixpkgs.nixlore.dev>
References: <32565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32565#issuecomment-361080127
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem in this case is closely related to https://github.com/PowerDNS/pdns/issues/6135, so possibly it has been fixed in some of the newer versions.  (The link is about secure->insecure CNAME, and your case is insecure->secure CNAME.)
