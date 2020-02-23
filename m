From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD Optimization compiler aocc
Date: Sun, 23 Feb 2020 09:27:54 +0000
Message-ID: <80626.c590049091@nixpkgs.nixlore.dev>
In-Reply-To: <80626@nixpkgs.nixlore.dev>
References: <80626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80626#issuecomment-590049091
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer  The compiler itself works fine / there is no requirement missing, nix just uses a lot of environment magic to make /include directories discoverable for the compiler. And because it is not documented how to package a compiler for NixOS its quite difficult to do so :/
