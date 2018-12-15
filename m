From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.busybox no longer builds
Date: Sat, 15 Dec 2018 18:34:01 +0000
Message-ID: <52074.c447588696@nixpkgs.nixlore.dev>
In-Reply-To: <52074@nixpkgs.nixlore.dev>
References: <52074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52074#issuecomment-447588696
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The buildInputs thing would still be needed if you are building static with glibc (see #51966).
