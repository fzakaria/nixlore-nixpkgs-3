From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add graph-tool
Date: Fri, 30 Jan 2015 12:19:29 +0000
Message-ID: <6059.c72193027@nixpkgs.nixlore.dev>
In-Reply-To: <6059@nixpkgs.nixlore.dev>
References: <6059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6059#issuecomment-72193027
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Memory seems to be limited in travis because cc process is killed, this derivation needs up to 4gb, build passes with `nix-build` on my computer.
