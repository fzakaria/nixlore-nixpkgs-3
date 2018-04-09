From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocamlify: fix build with OCaml 4.06
Date: Mon, 09 Apr 2018 17:47:24 +0000
Message-ID: <38373.c379836060@nixpkgs.nixlore.dev>
In-Reply-To: <38373@nixpkgs.nixlore.dev>
References: <38373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38373#issuecomment-379836060
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the clarification. Then it might be back-ported since 1. it does not break anything (AFAICT); and 2. it may benefit users using OCaml 4.06 on released channels (are there any such users? I don’t know).
