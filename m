From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: statik doesn't evaluate for some reason
Date: Sat, 11 May 2019 09:49:28 +0000
Message-ID: <61106.c491496709@nixpkgs.nixlore.dev>
In-Reply-To: <61106@nixpkgs.nixlore.dev>
References: <61106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61106#issuecomment-491496709
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`statik` [was added](https://github.com/NixOS/nixpkgs/commit/1d4a995) very recently, so I believe `nix-shell` uses older nixpkgs than you expect it to.
