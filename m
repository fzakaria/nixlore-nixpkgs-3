From: "jiridanek" <jiridanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake is unable to `find_package(Ruby)` because of unusual `with-soname` in ruby package
Date: Sat, 11 Apr 2020 15:28:38 +0000
Message-ID: <85001.c612446794@nixpkgs.nixlore.dev>
In-Reply-To: <85001@nixpkgs.nixlore.dev>
References: <85001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85001#issuecomment-612446794
X-GitHub-Login: jiridanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am looking at the following, with suspicion,

https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/development/interpreters/ruby/default.nix#L118-L120

CC maintainers @vrthra @manveru
