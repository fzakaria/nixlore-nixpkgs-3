From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: support on Darwin
Date: Tue, 22 Aug 2017 21:46:57 +0000
Message-ID: <8849.c324161100@nixpkgs.nixlore.dev>
In-Reply-To: <8849@nixpkgs.nixlore.dev>
References: <8849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8849#issuecomment-324161100
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas: According to [this thread](https://github.com/Homebrew/legacy-homebrew/issues/47428) on legacy-homebrew the ABI problem might be resolved with the newer version of clang. So I think we shouldn't loose all hope. With regards to the stdenv: clang is the default on darwin.
All I tried currently is the derivation I mentioned above. This thing takes forever to compile. :-/
