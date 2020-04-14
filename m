From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: Do not prefix version with `v`
Date: Tue, 14 Apr 2020 17:56:07 +0000
Message-ID: <85239.c613589307@nixpkgs.nixlore.dev>
In-Reply-To: <85239@nixpkgs.nixlore.dev>
References: <85239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85239#issuecomment-613589307
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You will need to move the `v` to `fetchFromGitHub`'s rev to compensate.

Also using `nix-env -i` without `-A` is not recommended.
