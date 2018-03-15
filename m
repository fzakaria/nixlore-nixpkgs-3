From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM-based cross compilation
Date: Thu, 15 Mar 2018 15:24:05 +0000
Message-ID: <36867.c373415106@nixpkgs.nixlore.dev>
In-Reply-To: <36867@nixpkgs.nixlore.dev>
References: <36867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36867#issuecomment-373415106
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyways, the point of this is to change how we package LLVM. Once we do that, we'll be able to *attempt* cross compiling any package we want, including Linux. Getting Linux to build with LLVM is an orthogonal concern.
