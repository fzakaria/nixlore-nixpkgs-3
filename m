From: "vyorkin" <vyorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.rpclib: init at 5.9.0
Date: Mon, 09 Sep 2019 09:04:54 +0000
Message-ID: <68305.c529371649@nixpkgs.nixlore.dev>
In-Reply-To: <68305@nixpkgs.nixlore.dev>
References: <68305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68305#issuecomment-529371649
X-GitHub-Login: vyorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the `minimumOCamlVersion` should be `4.04`, according to the https://github.com/mirage/ocaml-rpc/blob/2525190d7c95c4ad19f90e0d90796a59fa320847/rpclib.opam#L24, I've updated the PR.
