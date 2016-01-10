From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-pcre: use buildOcaml
Date: Sun, 10 Jan 2016 08:55:18 +0000
Message-ID: <12186.c170328343@nixpkgs.nixlore.dev>
In-Reply-To: <12186@nixpkgs.nixlore.dev>
References: <12186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12186#issuecomment-170328343
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds "hasSharedObjects = true;" which is needed (at least) when using camlp4 extensions which depend on pcre.
