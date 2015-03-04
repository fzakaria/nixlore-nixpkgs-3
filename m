From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add: XAPI (or Xenserver or XCP) + dependencies
Date: Wed, 04 Mar 2015 10:41:36 +0000
Message-ID: <5529.c77134021@nixpkgs.nixlore.dev>
In-Reply-To: <5529@nixpkgs.nixlore.dev>
References: <5529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5529#issuecomment-77134021
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Style note:
- We don't use camelCase in file names, so it should be `ocaml-xenstore-clients` (just like the upstream package name), not `ocaml-xenstoreClients`. 
- Likewise for the file names.
- Dashes are allowed in attribute/variables names, so it's better to write `ocaml-xenstore-clients` rather than `ocaml_xenstoreClients`.
