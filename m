From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ihaskell can't find ghc-pkg
Date: Sat, 20 Oct 2018 14:49:45 +0000
Message-ID: <47135.c431588279@nixpkgs.nixlore.dev>
In-Reply-To: <47135@nixpkgs.nixlore.dev>
References: <47135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47135#issuecomment-431588279
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe if I add haskellEnv to buildInputs, then ghc-pkg would be in PATH (will try when I get some cpu/drive), but I shouldn't have to specify it as clearly ihaskell can't work without it.
