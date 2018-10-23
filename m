From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlformat: init at 0.8
Date: Tue, 23 Oct 2018 13:51:19 +0000
Message-ID: <48823.c432255297@nixpkgs.nixlore.dev>
In-Reply-To: <48823@nixpkgs.nixlore.dev>
References: <48823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48823#issuecomment-432255297
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't even have `ocamlmerlin` globally installed. In the case of `ocamlformat` it makes even more sense to use it through `nix-shell` only to have it only in projects that use it. But anyways, the workaround I mentioned works for anyone who wants to use it through `nix-shell`.
