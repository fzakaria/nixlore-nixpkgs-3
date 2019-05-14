From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unison should be upgraded to 2.51.2
Date: Tue, 14 May 2019 18:21:53 +0000
Message-ID: <50255.c492352304@nixpkgs.nixlore.dev>
In-Reply-To: <50255@nixpkgs.nixlore.dev>
References: <50255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50255#issuecomment-492352304
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, `nixpkgs.unison` is still tied to OCaml 4.05, because that apparently works. It won't compile (with `enableX11`) with OCaml 4.06. I'll file a separate issue to track that.
