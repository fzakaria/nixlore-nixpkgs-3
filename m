From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libclang: No easy way to get correct command line arguments as there is for clang.
Date: Wed, 27 Feb 2019 18:14:11 +0000
Message-ID: <12453.c467971097@nixpkgs.nixlore.dev>
In-Reply-To: <12453@nixpkgs.nixlore.dev>
References: <12453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12453#issuecomment-467971097
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Followup for anyone who finds this issue and, like me, is in need of getting the libclang path for something like [chromatica.nvim](https://github.com/arakashic/chromatica.nvim) (a vim theme that asynchrounously validates against libclang). `clang-unwrapped` is what you need and libclang itself can be found in `"${clang-unwrapped.lib}/lib"`.
