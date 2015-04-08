From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't build happy or alex with GHCJS
Date: Wed, 08 Apr 2015 14:26:51 +0000
Message-ID: <7264.c90932287@nixpkgs.nixlore.dev>
In-Reply-To: <7264@nixpkgs.nixlore.dev>
References: <7264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7264#issuecomment-90932287
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `configuration-ghcjs.nix` should re-define attributes like `happy` and `alex` to refer to those from the GHC 7.10.1 package set?

Cc: @cstrahan
