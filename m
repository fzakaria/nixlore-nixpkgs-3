From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binutils: use shared libs
Date: Wed, 28 Nov 2018 00:56:19 +0000
Message-ID: <46056.c442277154@nixpkgs.nixlore.dev>
In-Reply-To: <46056@nixpkgs.nixlore.dev>
References: <46056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46056#issuecomment-442277154
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`./test-build binutils && nix path-info -S ./result`:
 * On `master`, `266253800`
 * On this branch, `70200080`

It's down from ~266M to ~70M. So let's go for the merge, as everyone appears to agree :)
