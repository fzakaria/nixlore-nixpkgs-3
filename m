From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: reduce closure size
Date: Thu, 16 Apr 2020 09:20:48 +0000
Message-ID: <13514.c614525844@nixpkgs.nixlore.dev>
In-Reply-To: <13514@nixpkgs.nixlore.dev>
References: <13514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13514#issuecomment-614525844
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Necrobumping here, but is there any reason to not use the builtin Heimdal Kerberos? It took me 2 days to find why my AD was so utterly broken: https://lists.samba.org/archive/samba/2018-July/216779.html

Edit: Also mentioned in the second Note of the Installation section here: https://wiki.archlinux.org/index.php/Samba/Active_Directory_domain_controller
