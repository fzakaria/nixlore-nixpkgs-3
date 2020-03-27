From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: Add "-r" to cp to make it work under Mac OS
Date: Fri, 27 Mar 2020 21:41:14 +0000
Message-ID: <83488.c605327157@nixpkgs.nixlore.dev>
In-Reply-To: <83488@nixpkgs.nixlore.dev>
References: <83488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83488#issuecomment-605327157
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling whatever causes the separate debug symbols to be created would be the best fix for now I think (I notice `-C debuginfo=2` in the output).

That said having proper support for debug info on darwin would be great, but that's probably a bit out of scope for this.
