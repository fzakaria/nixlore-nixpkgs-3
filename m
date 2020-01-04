From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot connect to Nix store via SSH
Date: Sat, 04 Jan 2020 04:39:10 +0000
Message-ID: <76860.c570756244@nixpkgs.nixlore.dev>
In-Reply-To: <76860@nixpkgs.nixlore.dev>
References: <76860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76860#issuecomment-570756244
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without changing anything, the problem resolved itself overnight. I did manually run `nix-store --serve` as root one time--not sure if this contributed.
