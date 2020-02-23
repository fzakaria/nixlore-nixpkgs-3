From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD Optimization compiler aocc
Date: Sun, 23 Feb 2020 19:47:34 +0000
Message-ID: <80626.c590108332@nixpkgs.nixlore.dev>
In-Reply-To: <80626@nixpkgs.nixlore.dev>
References: <80626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80626#issuecomment-590108332
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's fair, you can look at how `clangStdenv` is created, that's a similar use case to creating a std env with a different compiler

just also be aware that you will likely to had to build a different stdenv, which will require quite a bit of time for you to fully build something
