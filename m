From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No IPv6 Routers available
Date: Fri, 30 Mar 2018 11:15:53 +0000
Message-ID: <27111.c377504224@nixpkgs.nixlore.dev>
In-Reply-To: <27111@nixpkgs.nixlore.dev>
References: <27111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27111#issuecomment-377504224
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rszibele instead of `ifconfig` might not be the best choice for debugging. instead you should provide the output of `ip -6 a` and `ip -6 r`
