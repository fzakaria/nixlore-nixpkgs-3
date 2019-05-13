From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A nix-shell with awscli and Keras results in awscli not working (reporting a SyntaxError on command invocation)
Date: Mon, 13 May 2019 13:47:10 +0000
Message-ID: <42903.c491829144@nixpkgs.nixlore.dev>
In-Reply-To: <42903@nixpkgs.nixlore.dev>
References: <42903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42903#issuecomment-491829144
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't really a Nix problem, but a problem with upstream Python packages that have a resource/naming conflict. Should really be solved in the Python ecosystem. But we should report this on the manual about this edge case.
