From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Netpbm: CVE-2005-2471 not treated
Date: Sat, 07 Dec 2019 17:22:46 +0000
Message-ID: <75153.c562869952@nixpkgs.nixlore.dev>
In-Reply-To: <75153@nixpkgs.nixlore.dev>
References: <75153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75153#issuecomment-562869952
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the original "-dSAFER" is already enough to mitigate the CVE-2005-2471. But since Arch still uses "-dPARANOIDSAFER", we might as well use that too.
