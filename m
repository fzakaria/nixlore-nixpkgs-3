From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackage.ppx_import: init at 1.1
Date: Fri, 04 Nov 2016 18:27:52 +0000
Message-ID: <20164.c258511678@nixpkgs.nixlore.dev>
In-Reply-To: <20164@nixpkgs.nixlore.dev>
References: <20164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20164#issuecomment-258511678
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the `installPhase` you can use `opam-installer`, as what is done for instance in the `ptime` derivation: https://github.com/NixOS/nixpkgs/commit/3f0e1f4c83729111544f5aedb1f18f0e8bee0dbe
