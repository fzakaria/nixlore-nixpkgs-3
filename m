From: "scolobb" <scolobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibtex2html: init at 1.98
Date: Mon, 17 Oct 2016 15:01:13 +0000
Message-ID: <19627.c254233159@nixpkgs.nixlore.dev>
In-Reply-To: <19627@nixpkgs.nixlore.dev>
References: <19627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19627#issuecomment-254233159
X-GitHub-Login: scolobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to debug this package with `nix-shell`, it tells me it cannot create the corresponding directory under `/nix/store` ("Read-only file system").  The same thing happens with other OCaml packages, so I suppose the issue is not related to `bibtex2html`.
