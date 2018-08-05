From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: initrd/luks: allow to reuse passphrases, cleanup
Date: Sun, 05 Aug 2018 20:48:12 +0000
Message-ID: <29441.c410546942@nixpkgs.nixlore.dev>
In-Reply-To: <29441@nixpkgs.nixlore.dev>
References: <29441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29441#issuecomment-410546942
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just validated, works on my machine™ when applied on top of current `nixos-unstable` (even though there were no doubts about it).

My setup is:

 * One partition.
 * Passphrase for decryption.
