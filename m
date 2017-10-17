From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libroxml: init at 2.3.0 and osm2xmap: init at 2.0 c1f7b68
Date: Tue, 17 Oct 2017 23:47:34 +0000
Message-ID: <30068.c337412180@nixpkgs.nixlore.dev>
In-Reply-To: <30068@nixpkgs.nixlore.dev>
References: <30068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30068#issuecomment-337412180
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mpickering So all I just meant was `stdenv.mkDerivation rec {` for line 3, and `    url = "http://download.libroxml.net/pool/v2.x/${name}.tar.gz";` for line 6 for libroxml. But no worries it's no big deal to keep it as is either. :+1:
