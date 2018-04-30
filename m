From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terminus not found by fontconfig in 18.03
Date: Mon, 30 Apr 2018 22:15:15 +0000
Message-ID: <38017.c385545058@nixpkgs.nixlore.dev>
In-Reply-To: <38017@nixpkgs.nixlore.dev>
References: <38017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38017#issuecomment-385545058
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had this issue recur, nuked the cache to fix it, and then had it recur *again* in the space of a few hours during which I ran no nix operations whatsoever, although a long-running LLVM build required by a `nix-shell` invocation may have completed. It looks like this isn't (just) an issue with updates: something is actively mangling the cache.

edit: it just happened again in the last ten minutes o_O
