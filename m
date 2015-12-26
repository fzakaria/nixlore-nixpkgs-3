From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flex: disable tests when cross compiling
Date: Sat, 26 Dec 2015 12:53:53 +0000
Message-ID: <11898.c167322635@nixpkgs.nixlore.dev>
In-Reply-To: <11898@nixpkgs.nixlore.dev>
References: <11898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11898#issuecomment-167322635
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it not possible to set `crossAttrs.doCheck = false;` or something like that? It feels awkward to configure Nix to run the test suite, and then to delete the test suite so that Nix can't run it.
