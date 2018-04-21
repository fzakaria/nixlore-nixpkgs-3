From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] pijul: 0.8.0 -> 0.10.0
Date: Sat, 21 Apr 2018 15:28:06 +0000
Message-ID: <39287.c383305193@nixpkgs.nixlore.dev>
In-Reply-To: <39287@nixpkgs.nixlore.dev>
References: <39287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39287#issuecomment-383305193
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@P-E-Meunier I had trouble with the Cargo.lock file from the Nest, it seemed to be a patch with `>>>>>>>` lines (when cloning locally and viewing raw online). That's why I used `cargo update` to get the current Cargo.lock.

I can do the carnix thing if there is an 'official' Cargo.lock file. Why not just use `buildRustPackage` though? As @Mic92 said huge files are being avoided if possible, and `buildRustPackage` does indeed not need a big file.
