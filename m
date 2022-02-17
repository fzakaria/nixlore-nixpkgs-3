From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudoers.so permission problem
Date: Thu, 17 Feb 2022 17:04:05 +0000
Message-ID: <62594.c1043193285@nixpkgs.nixlore.dev>
In-Reply-To: <62594@nixpkgs.nixlore.dev>
References: <62594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62594#issuecomment-1043193285
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@litchipi The flake.nix had some syntax errors, but I got it working. It does *not* reproduce the issue for me. I really think this is only an issue on single-user installs of Nix.  Can you try whether you see the same issue with a [multi-user install](https://nixos.org/manual/nix/stable/installation/installing-binary.html) of nix?
