From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Malformed symbol table linking libiconv-osx
Date: Thu, 13 Oct 2016 01:32:50 +0000
Message-ID: <15335.c253386203@nixpkgs.nixlore.dev>
In-Reply-To: <15335@nixpkgs.nixlore.dev>
References: <15335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15335#issuecomment-253386203
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A note for posterity: You can put a `with-gcc:` field in a `stack.yaml`. I've had success using the `clang` from the darwin `stdenv`.
