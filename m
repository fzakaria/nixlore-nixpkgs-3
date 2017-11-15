From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Really obscure rust crash when compiling seemingly innocent library
Date: Wed, 15 Nov 2017 03:04:27 +0000
Message-ID: <27370.c344471817@nixpkgs.nixlore.dev>
In-Reply-To: <27370@nixpkgs.nixlore.dev>
References: <27370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27370#issuecomment-344471817
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is firefox using `dylib`? Does `cdylib` work? It might be a less obscure place to start the conversation on why they're not equivalent for these uses, since I think they're trying to discourage folks from using `dylib` except for compiler plugins.
