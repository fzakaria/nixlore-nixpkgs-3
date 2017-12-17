From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use buildRustCrate?
Date: Sun, 17 Dec 2017 13:28:39 +0000
Message-ID: <32720.c352255686@nixpkgs.nixlore.dev>
In-Reply-To: <32720@nixpkgs.nixlore.dev>
References: <32720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32720#issuecomment-352255686
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer i don't really know how `cargo` work (i.e. workspaces). But for example i just cloned your https://github.com/matthiasbeyer/imag, generate Cargo.lock and run `carnix` on top of it.
Got this: https://gist.github.com/ne-sted/e7e2aa6d7ecdee4e8c6624b9554826d4
