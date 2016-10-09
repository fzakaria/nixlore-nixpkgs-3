From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation needed: Purpose of nativeBuildInputs
Date: Sun, 09 Oct 2016 01:20:51 +0000
Message-ID: <19370.c252457902@nixpkgs.nixlore.dev>
In-Reply-To: <19370@nixpkgs.nixlore.dev>
References: <19370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19370#issuecomment-252457902
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stuff like flex/bison/pkg-config/cmake should hit there.  But also it does matter only on crosscompiling, when buildInputs resolved as _target_ arch, and nativeBuildInputs is _build_ arch.

btw would be nice if you retitle issue about fix documentation to be more clear
