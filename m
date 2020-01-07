From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install Python dependencies with Poetry
Date: Tue, 07 Jan 2020 18:36:34 +0000
Message-ID: <77119.c571714723@nixpkgs.nixlore.dev>
In-Reply-To: <77119@nixpkgs.nixlore.dev>
References: <77119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77119#issuecomment-571714723
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is known and fixed in https://github.com/NixOS/nixpkgs/commit/f0c39b4b633864d681de4b0ec8032418ca8d8838.

If you dont want to wait for channel progression you can get poetry from the [poetry2nix overlay](https://github.com/nix-community/poetry2nix).
