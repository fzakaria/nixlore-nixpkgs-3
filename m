From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler_HEAD: correct sha mismatch
Date: Fri, 21 Aug 2015 07:23:18 +0000
Message-ID: <9379.c133313974@nixpkgs.nixlore.dev>
In-Reply-To: <9379@nixpkgs.nixlore.dev>
References: <9379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9379#issuecomment-133313974
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of #9005 (and many other reports).

@bendlas: likely you have the source in nix store already. Here's how to test: `sudo nix-build --check -Q -A bundler_HEAD.src`.
