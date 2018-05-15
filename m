From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move backwards-compatible yet cross-unsafe mkDerivation behavior behind a single switch
Date: Tue, 15 May 2018 00:44:36 +0000
Message-ID: <36219.c389006589@nixpkgs.nixlore.dev>
In-Reply-To: <36219@nixpkgs.nixlore.dev>
References: <36219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36219#issuecomment-389006589
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/40529 puts the strict dependency handling behind `strictDeps` instead of `crossConfig`, which is much more intuitive is one might want strict deps without cross compiling too.
