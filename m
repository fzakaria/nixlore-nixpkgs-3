From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove Unstable Rust Packaging?
Date: Wed, 08 Jul 2015 07:32:22 +0000
Message-ID: <8697.c119469206@nixpkgs.nixlore.dev>
In-Reply-To: <8697@nixpkgs.nixlore.dev>
References: <8697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8697#issuecomment-119469206
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah IMO nixpkgs need only have stable, or maybe beta. No need for nightly/HEAD source builds unless we get a critical mass rustc developers using nixos (I'm sure @eddy can fend for himself :D).

I'm not sure our script belongs in it as downloading binaries is gross, but to compensate I made https://nixos.org/wiki/Rust so people have a way to discover it. I suppose whatever you do, good to document it too on that that page?
