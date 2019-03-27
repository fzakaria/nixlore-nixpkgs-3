From: "anton-trunov" <anton-trunov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml4.06.1-re2-0.11.0 installation fails on macOS
Date: Wed, 27 Mar 2019 03:17:14 +0000
Message-ID: <58178.c476953091@nixpkgs.nixlore.dev>
In-Reply-To: <58178@nixpkgs.nixlore.dev>
References: <58178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58178#issuecomment-476953091
X-GitHub-Login: anton-trunov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't really expect this to work. Because both `g++` and `c++` work on my machine.

Why do we get `make: g++: Command not found`? (in the original post) when clearly Nix has `g++`.
