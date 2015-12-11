From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: some drivers have problems with llvm-3.7
Date: Fri, 11 Dec 2015 16:11:39 +0000
Message-ID: <11467.c163977155@nixpkgs.nixlore.dev>
In-Reply-To: <11467@nixpkgs.nixlore.dev>
References: <11467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11467#issuecomment-163977155
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how archlinux does it by manually loading the modules: https://projects.archlinux.org/svntogit/community.git/tree/trunk/vboxservice.service?h=packages/virtualbox

I wonder, why were the modules loaded automatically before our systemd 227 switch? We changed something in nixos or virtualbox service?
