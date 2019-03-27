From: "anton-trunov" <anton-trunov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml4.06.1-re2-0.11.0 installation fails on macOS
Date: Wed, 27 Mar 2019 15:51:03 +0000
Message-ID: <58178.c477220827@nixpkgs.nixlore.dev>
In-Reply-To: <58178@nixpkgs.nixlore.dev>
References: <58178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58178#issuecomment-477220827
X-GitHub-Login: anton-trunov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought `g++` was in the base package. AFAIR, the Nix manual says we get a bunch of standard Unix tools. Probably it's the wrong assumption.

Could you point me towards the place where `g++` should be added to the dependencies of `re2`?
