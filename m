From: "vbmithr" <vbmithr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added OCaml release 4.02.0.
Date: Tue, 23 Sep 2014 08:11:45 +0000
Message-ID: <4197.c56487806@nixpkgs.nixlore.dev>
In-Reply-To: <4197@nixpkgs.nixlore.dev>
References: <4197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4197#issuecomment-56487806
X-GitHub-Login: vbmithr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 22/09/2014 23:05, vbgl wrote:

> Due to the now missing camlp4, some packages are broken. In particular opam and
> ocaml-extlib no longer build.

I'll fix them. I'm working on a tool to convert OPAM packages into
nix-expression for semi-automated inclusion of OCaml packages in nixpkgs.
