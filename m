From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nginx.<vhost>.enableSSL` also disables non-SSL HTTP connections, breaks ACME
Date: Mon, 17 Jul 2017 00:27:15 +0000
Message-ID: <27338.c315649122@nixpkgs.nixlore.dev>
In-Reply-To: <27338@nixpkgs.nixlore.dev>
References: <27338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27338#issuecomment-315649122
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I will implement @globin three-options suggestion tomorrow. It's easy now with `vhost.listen`.
