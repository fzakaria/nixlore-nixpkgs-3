From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python distutils does not use C++ compiler on darwin
Date: Mon, 03 Oct 2016 22:43:38 +0000
Message-ID: <18729.c251248635@nixpkgs.nixlore.dev>
In-Reply-To: <18729@nixpkgs.nixlore.dev>
References: <18729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18729#issuecomment-251248635
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This not a problem of Darwin, so maybe use `(stdenv.cc.isClang or false)` instead of `stdenv.isDarwin`.
