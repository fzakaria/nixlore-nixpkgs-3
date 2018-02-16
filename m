From: "jensbin" <jensbin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Additional CA trust certificates to be used in other packages
Date: Fri, 16 Feb 2018 08:17:57 +0000
Message-ID: <34855.c366170395@nixpkgs.nixlore.dev>
In-Reply-To: <34855@nixpkgs.nixlore.dev>
References: <34855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34855#issuecomment-366170395
X-GitHub-Login: jensbin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can anybody point into the right direction where ```security.pki.certificates``` (```modules/security/ca.nix```) is getting applied? It seems not to be in ```pkgs/data/misc/cacert/default.nix```.
I currently struggle with understanding the dependencies.
