From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A nix-shell with awscli and Keras results in awscli not working (reporting a SyntaxError on command invocation)
Date: Tue, 03 Jul 2018 12:25:56 +0000
Message-ID: <42903.c402137636@nixpkgs.nixlore.dev>
In-Reply-To: <42903@nixpkgs.nixlore.dev>
References: <42903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42903#issuecomment-402137636
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem appears to be related (in the ordering of buildInputs): https://github.com/NixOS/nixpkgs/issues/38369#issuecomment-379935922

Both are Python related!
