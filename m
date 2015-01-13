From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv substitute: avoid using a temporary file
Date: Tue, 13 Jan 2015 15:36:47 +0000
Message-ID: <5714.c69762831@nixpkgs.nixlore.dev>
In-Reply-To: <5714@nixpkgs.nixlore.dev>
References: <5714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5714#issuecomment-69762831
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do believe it is, but we don't really need to keep exactly the same semantics, as long as it's sensible our use cases remain working.

_BTW, I find non-intuitive that `>` redirection needs write permission for the file. Semantically I always think of it as creating a new file, regardless of whether there was one with the name or not._
