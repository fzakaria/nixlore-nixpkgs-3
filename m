From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build ppl and gmp correctly for building gcc48 on darwin
Date: Sun, 01 Jun 2014 17:48:58 +0000
Message-ID: <2522.c44783894@nixpkgs.nixlore.dev>
In-Reply-To: <2522@nixpkgs.nixlore.dev>
References: <2522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2522#issuecomment-44783894
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat No, that was not intentional, although it is a proper change.  ppl should be built with `-fexceptions`, according to what I've researched on the Net about using the C++ wrapper libraries for gmp.
