From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/{firewall,nat}: Standardize around an iptables-restore / nftables solution
Date: Tue, 15 Sep 2015 18:09:23 +0000
Message-ID: <4155.c140486482@nixpkgs.nixlore.dev>
In-Reply-To: <4155@nixpkgs.nixlore.dev>
References: <4155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4155#issuecomment-140486482
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's try to shrink the problem at least.

To address the external iptables rule I guess we need some intelligence in parsing iptables-save, in order to readd them in an eventual iptables-restore. Is that the only approach possible?
