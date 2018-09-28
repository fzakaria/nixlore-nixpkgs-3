From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rspamd: Remove non-working socket activation
Date: Fri, 28 Sep 2018 17:19:37 +0000
Message-ID: <47449.c425506379@nixpkgs.nixlore.dev>
In-Reply-To: <47449@nixpkgs.nixlore.dev>
References: <47449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47449#issuecomment-425506379
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos/tests/rspamd.nix`: The `socketActivated` test is still there and needs to be removed as well.
