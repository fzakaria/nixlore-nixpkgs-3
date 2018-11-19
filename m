From: "TomMD" <TomMD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on macOS fails with undefined symbols related to iconv.
Date: Mon, 19 Nov 2018 23:37:52 +0000
Message-ID: <46814.c440081914@nixpkgs.nixlore.dev>
In-Reply-To: <46814@nixpkgs.nixlore.dev>
References: <46814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46814#issuecomment-440081914
X-GitHub-Login: TomMD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is odd to hear, lrworth. I just got a new macbook today with 10.14, installed nixpkgs using nixpkgs-unstable as the channel (odd to me that this is default, coming from a debian background) and your above issue is exactly what I ran into when building https://github.com/matterhorn-chat/matterhorn

In short: I discourage closing the issue just yet.
