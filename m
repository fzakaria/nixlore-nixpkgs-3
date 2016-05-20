From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: fix SSL certificate error
Date: Fri, 20 May 2016 15:32:21 +0000
Message-ID: <15579.c220638757@nixpkgs.nixlore.dev>
In-Reply-To: <15579@nixpkgs.nixlore.dev>
References: <15579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15579#issuecomment-220638757
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gettting this: https://i.imgur.com/qZmyU0z.png
With `nixos-minimal-16.09pre83796.d541e0d-x86_64-linux.iso`
When I `export SSL_CERT_FILE=/etc/ssl/certs/ca-bundle.crt` it works fine -- this could be a fix but this patch just uses `cacert` from nixpkgs always instead.
