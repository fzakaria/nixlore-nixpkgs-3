From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC versions to keep
Date: Sun, 07 Jul 2013 20:05:01 +0000
Message-ID: <699.c20576512@nixpkgs.nixlore.dev>
In-Reply-To: <699@nixpkgs.nixlore.dev>
References: <699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/699#issuecomment-20576512
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a related note, gcc 4.6 doesn't build on stdenv-updates.  I don't know if anything uses it.  (I only noticed because I was trying to see if "stdenv = overrideGCC stdenv gcc46" fixes #707.)
