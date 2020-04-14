From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: Do not prefix version with `v`
Date: Tue, 14 Apr 2020 18:57:09 +0000
Message-ID: <85239.c613621975@nixpkgs.nixlore.dev>
In-Reply-To: <85239@nixpkgs.nixlore.dev>
References: <85239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85239#issuecomment-613621975
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd, just verfied locally:
```
hash mismatch in fixed-output derivation '/nix/store/lqj3sgbyfqrviii2mdgngpvdmj2zrbck-source':
  wanted: sha256:08dhk5s8rv41mjqbwfqwqmp6p6p9y7qc5yc76ljjd9l7j1phl7m0
  got:    sha256:08dhk5s8rv41mjqbwfqwqmp6p6p9y7qc5yc76ljjd9l7j1phl7mr
```
