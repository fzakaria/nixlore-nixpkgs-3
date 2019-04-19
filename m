From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] gcc: put target-specific libs in lib output
Date: Fri, 19 Apr 2019 16:27:01 +0000
Message-ID: <58606.c484948962@nixpkgs.nixlore.dev>
In-Reply-To: <58606@nixpkgs.nixlore.dev>
References: <58606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58606#issuecomment-484948962
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Thra11 it could also be this:
https://github.com/NixOS/nixpkgs/blob/6e13c77169ca5116b2817799afde24be44e396e5/pkgs/development/compilers/gcc/builder.sh#L147-L150
`targetConfig` is only set when cross compiling, i would just try removing the lines above.
