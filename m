From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook: 0.1.8 -> 0.3.1
Date: Mon, 05 Aug 2019 13:28:22 +0000
Message-ID: <65890.c518234094@nixpkgs.nixlore.dev>
In-Reply-To: <65890@nixpkgs.nixlore.dev>
References: <65890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65890#issuecomment-518234094
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr As far as I can tell, our Rust builds do not depend on `mdbook` (in fact nothing does, as per `rg -i 'mdbook'`). The Rust documentation that we do build as part of the standard platform is just what `rustdoc` creates, which is separate from the book(s).

Hence I don't think this comment is relevant for `nixpkgs`, but if a Nix user wants to contribute to upstream Rust books they will need to get an older version of the tool to build them.
