From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OCaml: default to version 4.09
Date: Sun, 05 Apr 2020 23:03:29 +0000
Message-ID: <83592.c609499728@nixpkgs.nixlore.dev>
In-Reply-To: <83592@nixpkgs.nixlore.dev>
References: <83592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83592#issuecomment-609499728
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocaml-gettext needs to be updated to unbreak vagrant via libguestfs. (0.3.8 depends on camlp4 which [does not support 4.09](https://github.com/camlp4/camlp4/pull/153/commits/ea05c68d2de239d904c5c5288e67efc0ef2dd952), 0.4.0 [says](https://github.com/gildor478/ocaml-gettext/releases) that it has switched from camlp4 to ppx.)
