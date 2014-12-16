From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't download cache info from cache.nixos.org
Date: Tue, 16 Dec 2014 10:39:58 +0000
Message-ID: <5349.c67140835@nixpkgs.nixlore.dev>
In-Reply-To: <5349@nixpkgs.nixlore.dev>
References: <5349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5349#issuecomment-67140835
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, Nix expects `SSL_CERT_FILE` or `CURL_CA_BUNDLE` to be set. Nix 1.8 does try some default locations (`/etc/ssl/certs/ca-bundle.crt` and `/etc/ssl/certs/ca-certificates.crt`).
