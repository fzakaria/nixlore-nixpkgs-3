From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arcanist fails to build on macOS because of failing dependency php-7.1.9
Date: Wed, 01 Nov 2017 01:58:47 +0000
Message-ID: <31059.c340956580@nixpkgs.nixlore.dev>
In-Reply-To: <31059@nixpkgs.nixlore.dev>
References: <31059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31059#issuecomment-340956580
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you got this working, can you create a PR adding that CXXFLAGS attr to the derivation as optional for darwin only?
