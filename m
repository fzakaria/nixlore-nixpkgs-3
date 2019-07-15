From: "Amar1729" <Amar1729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] (wip) init infer at v0.15.0
Date: Mon, 15 Jul 2019 14:02:52 +0000
Message-ID: <52408.c511415380@nixpkgs.nixlore.dev>
In-Reply-To: <52408@nixpkgs.nixlore.dev>
References: <52408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52408#issuecomment-511415380
X-GitHub-Login: Amar1729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pitometsu thanks for the advice. I'm trying an approach right now by just manually setting OPAMROOT to a subdir under `$out` but that doesn't seem like a good convention. I'll check out `buildOcaml` and `buildDunePackage`, especially now since infer 0.16+ has upgraded to opam 2.0.
