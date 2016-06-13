From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation without an "out" output not possible
Date: Mon, 13 Jun 2016 08:35:34 +0000
Message-ID: <16182.c225519723@nixpkgs.nixlore.dev>
In-Reply-To: <16182@nixpkgs.nixlore.dev>
References: <16182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16182#issuecomment-225519723
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And, there's actually that suggestion to setup these variables during nix evaluation already and always export some aliases, e.g. `.dev` and `.bin`, even if they do _not_ have separate outputs.
