From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross Compiling Haskell to Windows
Date: Fri, 09 Mar 2018 00:36:36 +0000
Message-ID: <36200.c371673733@nixpkgs.nixlore.dev>
In-Reply-To: <36200@nixpkgs.nixlore.dev>
References: <36200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36200#issuecomment-371673733
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314
- for the iOS stuff you may want to use the llvmng backend; ping me when you are building the compiler.
- the derivation reuses the `ghcHEAD` attribute, I could not make it work injecting a custom new attribute (e.g. `myghc`) as that didn’t show up in the buildPackags.
