From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use buildRustCrate?
Date: Sun, 17 Dec 2017 14:02:11 +0000
Message-ID: <32720.c352257806@nixpkgs.nixlore.dev>
In-Reply-To: <32720@nixpkgs.nixlore.dev>
References: <32720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32720#issuecomment-352257806
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer just regenerated with `carnix --standalone` and... `nix-build <your file> -A imag_0_5_0` works fine! 8GB RAM there.
