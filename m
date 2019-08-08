From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildOcaml: remove camlp4 dependency
Date: Thu, 08 Aug 2019 10:03:27 +0000
Message-ID: <65632.c519454903@nixpkgs.nixlore.dev>
In-Reply-To: <65632@nixpkgs.nixlore.dev>
References: <65632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65632#issuecomment-519454903
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was prompted by a user of the #ocaml channel on the ReasonML Discord trying to update OCaml packages to use OCaml 4.08. But yes, for sure we should try to remove most packages using `buildOcaml` instead: these are often older versions of packages that I suppose are kept because of some reverse dependencies but I don't know how to check this.
