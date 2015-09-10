From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml packaging seems broken e.g. ocsigen
Date: Thu, 10 Sep 2015 17:54:14 +0000
Message-ID: <9749.c139325656@nixpkgs.nixlore.dev>
In-Reply-To: <9749@nixpkgs.nixlore.dev>
References: <9749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9749#issuecomment-139325656
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About your first issue (`ocsigenserver` failing): does the native version of the server (`ocsigenserver.opt`) work? is your issue solved by the following change: https://github.com/NixOS/nixpkgs/commit/cbd2ae34751361cbae039f6066459493fa3a0885?

About your second issue (errors when compiling OCaml programs in a specific environment): could you be more precise about the code you attempt to compile and the compilation commands you use? (i.e., provide a minimal example to help understanding and fixing the issue). Thanks.
