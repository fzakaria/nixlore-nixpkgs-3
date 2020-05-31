From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql_ppx: init at 0.7.1
Date: Sun, 31 May 2020 11:29:16 +0000
Message-ID: <88931.c636458373@nixpkgs.nixlore.dev>
In-Reply-To: <88931@nixpkgs.nixlore.dev>
References: <88931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88931#issuecomment-636458373
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package isn't documented as not working on Aarch, but on the other hand, given that native OCaml/ReasonML support was added only relatively recently, it isn't surprising that it wasn't tested on this architecture before. What do you suggest we do? Is it common for an OCaml package to fail to run correctly on this particular architecture?
