From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx and Acme dependency.
Date: Fri, 12 Aug 2016 17:11:44 +0000
Message-ID: <17686.c239504366@nixpkgs.nixlore.dev>
In-Reply-To: <17686@nixpkgs.nixlore.dev>
References: <17686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17686#issuecomment-239504366
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ibrahimsag Are you on 16.03? This is fixed in master and will be fixed in 16.09. We now generate self-signed certificates for bootstrapping.
