From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix doesn't like the hardened profile
Date: Tue, 02 Jul 2019 02:32:00 +0000
Message-ID: <64078.c507493617@nixpkgs.nixlore.dev>
In-Reply-To: <64078@nixpkgs.nixlore.dev>
References: <64078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64078#issuecomment-507493617
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to `scudo` (nix at least works, but manpages are shot for me) or back to `libc`. Related, #60187 and #61489.
