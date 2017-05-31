From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchdarcs: add SSL_CERT_FILE environment variable
Date: Wed, 31 May 2017 12:28:16 +0000
Message-ID: <25251.c305174313@nixpkgs.nixlore.dev>
In-Reply-To: <25251@nixpkgs.nixlore.dev>
References: <25251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25251#issuecomment-305174313
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Ah, yes, of course. Since we are checking hashes anyway, all of the `fetch*` functions should probably get rid of the `pkgs.cacert` dependency and just somehow force unsecure download.
