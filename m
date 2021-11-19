From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable debug symbols for all packages
Date: Fri, 19 Nov 2021 04:11:37 +0000
Message-ID: <18530.c973718903@nixpkgs.nixlore.dev>
In-Reply-To: <18530@nixpkgs.nixlore.dev>
References: <18530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18530#issuecomment-973718903
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a hard time when debugging `firefox` issues recently due to the lack of debug symbols.

I also ran into the issue of `separateDebugInfo` not recognizing artifacts from LLVM toolchain when trying to enable debug symbols for `firefox`. See #146275
