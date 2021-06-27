From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't compile go project with cgo
Date: Sun, 27 Jun 2021 00:46:42 +0000
Message-ID: <52706.c869080639@nixpkgs.nixlore.dev>
In-Reply-To: <52706@nixpkgs.nixlore.dev>
References: <52706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52706#issuecomment-869080639
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution is to run go in a nix-shell: https://nixos.wiki/wiki/Go#Using_cgo_on_NixOS
