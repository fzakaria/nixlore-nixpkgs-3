From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: propagate `curl` and `unzip` dependencies
Date: Fri, 27 Apr 2018 18:32:02 +0000
Message-ID: <39619.c385056541@nixpkgs.nixlore.dev>
In-Reply-To: <39619@nixpkgs.nixlore.dev>
References: <39619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39619#issuecomment-385056541
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ofborg build failure is due to the `ocaml` dependency not building, so I think we can safely say it's unrelated to this PR.
