From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lisp-modules generation broke/flaky?
Date: Mon, 12 Feb 2018 19:47:17 +0000
Message-ID: <32344.c365040151@nixpkgs.nixlore.dev>
In-Reply-To: <32344@nixpkgs.nixlore.dev>
References: <32344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32344#issuecomment-365040151
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: circular dependency: on source-tarball-level it is a self-dependency, on ASDF-level it is a normal dependency, but unfortunately it is a circular dependency on file-level. Therefore `cl-postgres` now comes with `simple-date` non-removed because to hell with that.
