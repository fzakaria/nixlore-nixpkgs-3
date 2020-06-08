From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.armv7l-hf-multiplatform.btrfs-progs fails to build
Date: Mon, 08 Jun 2020 14:01:29 +0000
Message-ID: <50925.c640625801@nixpkgs.nixlore.dev>
In-Reply-To: <50925@nixpkgs.nixlore.dev>
References: <50925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50925#issuecomment-640625801
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It takes the header from x86 instead of arm hence it fails because `long` is shorter from the looks of it.
