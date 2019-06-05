From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dune: 1.9.2 -> 1.10.0
Date: Wed, 05 Jun 2019 07:45:47 +0000
Message-ID: <62256.c498975780@nixpkgs.nixlore.dev>
In-Reply-To: <62256@nixpkgs.nixlore.dev>
References: <62256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62256#issuecomment-498975780
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From talking to @diml on yoriyuki/Camomile@505202b, it would seem that it could be a Dune bug that we have three packages using jbuilder that do not build with the new version of Dune:
- https://github.com/mfp/ocaml-sqlexpr/tree/0.9.0/src
- https://github.com/yoriyuki/Camomile/tree/1.0.1
- https://github.com/ocsigen/lwt_camlp4/tree/45f25a081e01071ab566924b48ba5f7553bb33ac
