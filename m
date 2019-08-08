From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildOcaml: remove camlp4 dependency
Date: Thu, 08 Aug 2019 21:09:44 +0000
Message-ID: <65632.c519688470@nixpkgs.nixlore.dev>
In-Reply-To: <65632@nixpkgs.nixlore.dev>
References: <65632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65632#issuecomment-519688470
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will say that having a common helper for building a package for ocaml stil helps in dealing with ocaml-specific boiler-plate/standardization problems such as:
 - consistent naming of packages
 - setting environment variables such as CAML_LD_LIBRARY_PATH
 - setting default needed packages E.g ocaml, ocamlbuild
