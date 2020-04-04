From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: extract optional dependencies
Date: Sat, 04 Apr 2020 07:18:35 +0000
Message-ID: <84008.c608988444@nixpkgs.nixlore.dev>
In-Reply-To: <84008@nixpkgs.nixlore.dev>
References: <84008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84008#issuecomment-608988444
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just out of curiosity: In the original derivation, does `emacs` end up in the runtime closure just due to the `substituteInPlace` part? Then I guess this could be solved by putting `notmuch-emacs-mua` into a different output (assuming that nix tracks runtime dependencies per output)?
