From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang does not add executable rights to an existing output file on macOS
Date: Mon, 11 Mar 2019 16:59:21 +0000
Message-ID: <57120.c471627993@nixpkgs.nixlore.dev>
In-Reply-To: <57120@nixpkgs.nixlore.dev>
References: <57120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57120#issuecomment-471627993
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it makes sense to bump ld64 for this (there are lots of other reasons to want the newer stuff too). I looked at it a while ago but never finished it (now noticing there are a few places I merged badly)

https://github.com/matthewbauer/cctools-port/commits/cctools-921-ld64-409.12

If anyone wants to take that up feel free. Otherwise, we might be able to get a quick patch that adds apfs support to ld64.
