From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocamlPackages.dolmen: 0.10 -> 0.11, alt-ergo: 2.6.5 -> 2.7.0pre3, colibri2: 0.6 -> 0.7.1, why3find: 1.3.1 -> 1.4.0
Date: Thu, 17 Dec 2026 12:51:27 +0000
Message-ID: <603639.c7806510549@nixpkgs.nixlore.dev>
In-Reply-To: <603639@nixpkgs.nixlore.dev>
References: <603639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603639#issuecomment-7806510549
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it indeed breaks Owi.

```
--------- Report for 'x86_64-linux' ---------
1 package failed to build:
owi

13 packages built:
alt-ergo ocamlPackages.dolmen_loop ocamlPackages.camlid ocamlPackages.dolmen colibri2 ocamlPackages.dolmen_model ocamlPackages.dolmen_type ocamlPackages.flint ocamlPackages.mlcuddidl ocamlPackages.dolmen_lsp ocamlPackages.symex ocamlPackages.smtml why3find
```

Should we wait for a release of Alt-Ergo and stmtl to avoid unstable versions?
An other option would be to keep both Dolmen 0.10 and 0.11
