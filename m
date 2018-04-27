From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: propagate `curl` and `unzip` dependencies
Date: Fri, 27 Apr 2018 18:46:13 +0000
Message-ID: <39619.c385060284@nixpkgs.nixlore.dev>
In-Reply-To: <39619@nixpkgs.nixlore.dev>
References: <39619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39619#issuecomment-385060284
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the `ocaml` build failure on aarch64, I guess it is due to https://github.com/ocaml/ocaml/pull/1330 that was fixed in 4.06, so there isn't much to do right now (apart from bumping to what package `ocaml` points? I don't know what is the policy about that)
