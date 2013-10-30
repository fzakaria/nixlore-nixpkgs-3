From: "msackman" <msackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go does not play nice with x509
Date: Wed, 30 Oct 2013 23:00:47 +0000
Message-ID: <1152.c27447425@nixpkgs.nixlore.dev>
In-Reply-To: <1152@nixpkgs.nixlore.dev>
References: <1152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1152#issuecomment-27447425
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I've just come across https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/go/cacert.patch

I think this is a non-bug then - I was running go-binaries compiled elsewhere (docker). Sadly compiling docker requires running docker it would seem, hence coming across this issue. Given the above, I'm sure this bug is invalid. Closing.
