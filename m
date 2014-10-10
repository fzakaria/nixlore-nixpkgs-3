From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang wrapper depends unnecessarily on gcc
Date: Fri, 10 Oct 2014 14:13:13 +0000
Message-ID: <4411.c58660991@nixpkgs.nixlore.dev>
In-Reply-To: <4411@nixpkgs.nixlore.dev>
References: <4411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4411#issuecomment-58660991
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libc++` covers `libstdc++`, `compiler-rt` covers `libgcc`, the only thing I'm not sure about is the C runtime files (e.g. `crt0.o`), none of those packages seem to come with them (but maybe clang does it another way)
