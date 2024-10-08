From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Builds use C-specific flags during Fortran builds
Date: Tue, 08 Oct 2024 14:05:23 +0000
Message-ID: <27218.c2399954912@nixpkgs.nixlore.dev>
In-Reply-To: <27218@nixpkgs.nixlore.dev>
References: <27218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27218#issuecomment-2399954912
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very inconvenient if you're mixing compilers which support different flags and want to use a NIX_CFLAGS_COMPILE value that your fortran compiler errors out on, rather than just showing a warning.
