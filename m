From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] optee: 4.7.0 -> 4.11.0, add new platforms
Date: Mon, 14 Dec 2026 18:36:40 +0000
Message-ID: <602133.rc4918230475@nixpkgs.nixlore.dev>
In-Reply-To: <602133.patch.473b7f3baf19@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev> <602133.patch.473b7f3baf19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133#discussion_r4918230475
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214183640.RvXU42WkGvQu9Ga8M482PSRg0Z8QO1MBFmGjHm1HMNU@z>

> diff --git a/pkgs/by-name/sc/scp-firmware-source/package.nix b/pkgs/by-name/sc/scp-firmware-source/package.nix

should this be called something like `scp-firmware-source` since nothing is being built here?
