From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systematize the error-prone stdenv bootstrapping dance
Date: Thu, 08 Dec 2016 15:40:59 +0000
Message-ID: <11486.c265771273@nixpkgs.nixlore.dev>
In-Reply-To: <11486@nixpkgs.nixlore.dev>
References: <11486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11486#issuecomment-265771273
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not entirely. I get that the primarily compiler (gcc, clang) can only be bootstrapped in so few stages, and I get trying to make sure nothing keeps a runtime dependency on the bootstrap archive (or its contents). I do not have intuition for the difficulty of the latter---shouldn't most those runtime dependencies just not exist in the first place?
