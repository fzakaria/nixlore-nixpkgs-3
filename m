From: "ecraven" <ecraven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apache-httpd: adding support for sslServerChain
Date: Fri, 27 Mar 2015 12:28:06 +0000
Message-ID: <7027.c86926630@nixpkgs.nixlore.dev>
In-Reply-To: <7027@nixpkgs.nixlore.dev>
References: <7027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7027#issuecomment-86926630
X-GitHub-Login: ecraven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The certificate I use needs an extra intermediate chain file.
Would you prefer not to make the SSLCertificateChainFile apache option available at all? It's just easier than using extraConfig, for me.
