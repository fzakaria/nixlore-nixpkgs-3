From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] evcxr: init at 0.3.3
Date: Sun, 21 Jul 2019 00:01:48 +0000
Message-ID: <60675.c513507807@nixpkgs.nixlore.dev>
In-Reply-To: <60675@nixpkgs.nixlore.dev>
References: <60675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60675#issuecomment-513507807
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the `cargoSha256` hash that needed to be altered after the last `cargo-vendor` bump. Also ensured that `cc` is always available by wrapping the binary.

@GrahamcOfBorg build evcxr
