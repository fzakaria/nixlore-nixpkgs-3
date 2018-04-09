From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocamlify: fix build with OCaml 4.06
Date: Mon, 09 Apr 2018 15:39:10 +0000
Message-ID: <38373.c379796183@nixpkgs.nixlore.dev>
In-Reply-To: <38373@nixpkgs.nixlore.dev>
References: <38373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38373#issuecomment-379796183
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl we backport patch releases (0.0.1 -> 0.0.2), bug/build fixes and security updates.
Optionally also new packages, that don't break anything.
If the change here also fixes the build on stable, it should be back ported.
