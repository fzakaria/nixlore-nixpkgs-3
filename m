From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Remove camlp5 transitional
Date: Wed, 10 Oct 2018 21:48:43 +0000
Message-ID: <48159.c428745162@nixpkgs.nixlore.dev>
In-Reply-To: <48159@nixpkgs.nixlore.dev>
References: <48159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48159#issuecomment-428745162
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `override` function for packages build with `ocamlPackages.callPackage` works the same as for other packages build with `callPackages` from all-packages. There is only a different scope used. So arguments are also coming from ocamlPackages.
