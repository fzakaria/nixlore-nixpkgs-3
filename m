From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documenting Nix attributes in source files
Date: Mon, 04 May 2015 13:52:28 +0000
Message-ID: <7692.c98709894@nixpkgs.nixlore.dev>
In-Reply-To: <7692@nixpkgs.nixlore.dev>
References: <7692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7692#issuecomment-98709894
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman Documentation of 0-ary attributes should be possible within one line in normal cases and as history teaches us variable names themselves are often ambiguous.

Library functions should be rigorously documented in any case (and in the code).

Of course arguments for lambdas you put into well-specified higher-order functions shouldn’t need documentation in the normal case, so no clutter there.
