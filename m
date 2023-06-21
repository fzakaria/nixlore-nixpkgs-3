From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.jupyter: init at f886e34
Date: Wed, 21 Jun 2023 12:12:56 +0000
Message-ID: <82203.r1490577871@nixpkgs.nixlore.dev>
In-Reply-To: <82203@nixpkgs.nixlore.dev>
References: <82203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82203#pullrequestreview-1490577871
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When trying to execute the build derivation it throws an error about opam, this might be fixed after version updates and a rebase. 
```
./result/bin/ocaml-jupyter-opam-genspec: line 3: opam: command not found
```
