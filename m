From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam, aspcud: init packages for external solver
Date: Thu, 08 Sep 2016 08:31:06 +0000
Message-ID: <16938.c245529426@nixpkgs.nixlore.dev>
In-Reply-To: <16938@nixpkgs.nixlore.dev>
References: <16938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16938#issuecomment-245529426
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce the `x509` error locally. Maybe it is just a travis quirk…

Also, `clasp` and `aspcud` should have a `meta.platforms` attribute rather than a `meta.platform` one (notice the missing final -s).
