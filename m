From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add: XAPI (or Xenserver or XCP) + dependencies
Date: Sat, 14 Mar 2015 08:04:44 +0000
Message-ID: <5529.c80113221@nixpkgs.nixlore.dev>
In-Reply-To: <5529@nixpkgs.nixlore.dev>
References: <5529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5529#issuecomment-80113221
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What a large work! Amazing.

Is it necessary to have only one large commit? It would be easier to
review if split a little bit…

There is an evaluation error in
pkgs/applications/virtualization/xapi/xapi-storage-script/default.nix
xapi-storage vs. xapiStorage

I agree with @falsifian: the attributes inside ocamlPackages need not be
prefixed with ocaml_. The same goes for the directories under
pkgs/development/ocaml-modules/

The URL of ocaml-text sources is wrong.

Some packages are already in nixpkgs. They might have been added recently:
-  ocplib-endian
-  re
-  stringext
-  enumerate
-  fileutils
-  jsonm
-  cstruct
-  ezjsonm
-  uri
-  io-page
