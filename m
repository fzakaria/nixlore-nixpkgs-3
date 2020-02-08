From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-ext4-fs: fall back to resize2fs -M if exact resize fails
Date: Sat, 08 Feb 2020 15:03:57 +0000
Message-ID: <79368.c583744294@nixpkgs.nixlore.dev>
In-Reply-To: <79368@nixpkgs.nixlore.dev>
References: <79368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79368#issuecomment-583744294
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not aware of any drawbacks but I'm no expert when it comes to `e2fsprogs`. It could affect reproducibility but it's improbable as the result mkfs + file copies should be deterministic.
