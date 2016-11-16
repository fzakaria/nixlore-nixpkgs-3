From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Wed, 16 Nov 2016 17:23:30 +0000
Message-ID: <16540.c261011497@nixpkgs.nixlore.dev>
In-Reply-To: <16540@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#issuecomment-261011497
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ones that I think matter in this case are https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L114-L116

Basically, `NIX_CXXSTDLIB_COMPILE`, `NIX_CXXSTDLIB_LINK`, and perhaps making the default `default_cxx_stdlib_compile` into something non-empty on darwin. I hate how complicated the wrapper is 😦. cc @shlevy
