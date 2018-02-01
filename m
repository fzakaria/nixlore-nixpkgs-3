From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd_clientlib, ncmpc: fix on Darwin
Date: Thu, 01 Feb 2018 23:35:49 +0000
Message-ID: <34445.c362437827@nixpkgs.nixlore.dev>
In-Reply-To: <34445@nixpkgs.nixlore.dev>
References: <34445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34445#issuecomment-362437827
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably fix meson at some point, but this is harmless if the install_name is already correct so we can do this until then.
