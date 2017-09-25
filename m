From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libproxy and network-manager-applet depend on webkitgtk
Date: Mon, 25 Sep 2017 14:46:04 +0000
Message-ID: <29775.c331904626@nixpkgs.nixlore.dev>
In-Reply-To: <29775@nixpkgs.nixlore.dev>
References: <29775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29775#issuecomment-331904626
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picking #29776 on the 17.09 branch, I get a reduction from 376 to 290 MiB for libproxy, which is great but still a major increase over 17.03 (where it was 58 MiB). This appears to be due to the dependency on network-manager (9b4e170f72db7d7239249a7048fe9b0d1e17a728).
