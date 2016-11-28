From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld-wrapper.sh complaints about impure path when /nix is a symlink
Date: Mon, 28 Nov 2016 09:34:04 +0000
Message-ID: <16298.c263223977@nixpkgs.nixlore.dev>
In-Reply-To: <16298@nixpkgs.nixlore.dev>
References: <16298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16298#issuecomment-263223977
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp not surprising, the store path is part of the cache hash keys, changing it makes everything "uncached"
