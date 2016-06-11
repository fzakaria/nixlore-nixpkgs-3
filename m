From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow spaces in variables set through makeWrapperArgs
Date: Sat, 11 Jun 2016 14:00:04 +0000
Message-ID: <14753.c225363723@nixpkgs.nixlore.dev>
In-Reply-To: <14753@nixpkgs.nixlore.dev>
References: <14753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14753#issuecomment-225363723
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, staged but it breaks some setup code for nixos tests: https://github.com/NixOS/nixpkgs/blob/staging/nixos/lib/testing.nix#L116 I couldn't find a quick solution, but I'll try to get to it later, unless someone else fixes it before that.
