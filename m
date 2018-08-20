From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskell: disable library profiling for static executables
Date: Mon, 20 Aug 2018 22:58:36 +0000
Message-ID: <45406.c414490705@nixpkgs.nixlore.dev>
In-Reply-To: <45406@nixpkgs.nixlore.dev>
References: <45406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45406#issuecomment-414490705
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm what @mpickering said. This mostly affects top-level attributes in [all-packages.nix](https://github.com/NixOS/nixpkgs/blob/14492d664585fcef3d0b86c6bcb7215d92ab63de/pkgs/top-level/all-packages.nix) and doesn't affect `haskell.packages`.
