From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python.withPackages does not honor lowPrio
Date: Sat, 21 Dec 2019 15:19:40 +0000
Message-ID: <76135.c568188615@nixpkgs.nixlore.dev>
In-Reply-To: <76135@nixpkgs.nixlore.dev>
References: <76135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76135#issuecomment-568188615
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lowPrio` adjusts `meta.priority` that is used by `nix-env`, this is it's documented behaviour:
https://github.com/NixOS/nixpkgs/blob/2095b4de34a7fd76f50bec02d1cd9d12dace7697/lib/meta.nix#L48-L55
https://github.com/NixOS/nixpkgs/blob/2095b4de34a7fd76f50bec02d1cd9d12dace7697/doc/stdenv/meta.xml#L197-L206
