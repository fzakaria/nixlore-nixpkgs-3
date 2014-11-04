From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Ocaml
Date: Tue, 04 Nov 2014 13:16:01 +0000
Message-ID: <4806.c61637518@nixpkgs.nixlore.dev>
In-Reply-To: <4806@nixpkgs.nixlore.dev>
References: <4806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4806#issuecomment-61637518
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ehmry `opam list  '*' -e` gives a list of external dependencies that is 150+ items long and growing, so it seems like addressing individual package dependency issues in the OPAM expression would be a losing battle.  

Using Nix to install individual OCaml packages and their dependencies seems to be the right way to deal with this.  My nix-shell method is just an ad hoc way around this.
