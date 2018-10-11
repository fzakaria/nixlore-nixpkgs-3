From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Remove camlp5 transitional
Date: Thu, 11 Oct 2018 06:08:02 +0000
Message-ID: <48159.c428832118@nixpkgs.nixlore.dev>
In-Reply-To: <48159@nixpkgs.nixlore.dev>
References: <48159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48159#issuecomment-428832118
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What you usually want to override, its the full `ocamlPackages` package set, which is not an argument to `callPackage`; hence my question.
