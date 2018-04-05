From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenJump should depend on Java
Date: Thu, 05 Apr 2018 15:05:28 +0000
Message-ID: <38452.c378968600@nixpkgs.nixlore.dev>
In-Reply-To: <38452@nixpkgs.nixlore.dev>
References: <38452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38452#issuecomment-378968600
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs to be wrapped with `wrapProgram` as described in the manual: https://nixos.org/nixpkgs/manual/#sec-language-java
