From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-scripted: fix a container networking bug
Date: Sun, 23 Sep 2018 21:48:29 +0000
Message-ID: <47252.c423850476@nixpkgs.nixlore.dev>
In-Reply-To: <47252@nixpkgs.nixlore.dev>
References: <47252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47252#issuecomment-423850476
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also found that despite our apparent fix, the original problem we intended to fix reappeared: https://github.com/NixOS/nixops/issues/833

We don't know yet why it is.
