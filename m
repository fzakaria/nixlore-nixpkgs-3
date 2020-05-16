From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: future painpoints in building nix packages from source
Date: Sat, 16 May 2020 15:10:24 +0000
Message-ID: <46764.c629660965@nixpkgs.nixlore.dev>
In-Reply-To: <46764@nixpkgs.nixlore.dev>
References: <46764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46764#issuecomment-629660965
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For deterministic reasons, I thought using https://github.com/WebAssembly/wabt/pull/1408.patch wasn't recommended. I'm pretty sure I checked the old patch was still present after I force pushed but I'll update it.
