From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gdb: configure with stdenv.cc.cc.lib safe path
Date: Mon, 18 Nov 2019 01:00:45 +0000
Message-ID: <73574.c554809576@nixpkgs.nixlore.dev>
In-Reply-To: <73574@nixpkgs.nixlore.dev>
References: <73574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73574#issuecomment-554809576
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems good, but in general what are these safe plugins and where do they come from? I ask because long term I want to always use separate derivations for libgcc, libstdc++, etc, just as we do for compiler-rt and libc++, etc (https://github.com/NixOS/nixpkgs/issues/26004).
