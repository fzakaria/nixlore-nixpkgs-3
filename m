From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: needs .desktop entry
Date: Tue, 16 Dec 2014 21:13:33 +0000
Message-ID: <5347.c67232946@nixpkgs.nixlore.dev>
In-Reply-To: <5347@nixpkgs.nixlore.dev>
References: <5347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5347#issuecomment-67232946
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm the problem. `nix-build -A firefox` only has `bin` and `lib` subdirs.
