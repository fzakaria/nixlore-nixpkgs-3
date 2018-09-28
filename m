From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to build nix package with stack for running on other linux?
Date: Fri, 28 Sep 2018 09:14:23 +0000
Message-ID: <47454.c425374678@nixpkgs.nixlore.dev>
In-Reply-To: <47454@nixpkgs.nixlore.dev>
References: <47454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47454#issuecomment-425374678
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the interpreter library and dependency library has different path between 
nixos => /nix/store/hwwqshlmazzjzj7yhrkyjydxamvvkfd3-glibc-2.26-131/lib/ld-linux-x86-64.so.2
and other linux(/lib64/ld-linux-x86-64.so.2)

i'm trying stack2nix to resolve it
