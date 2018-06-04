From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevent: Pull in patches to support LibreSSL 2.7.
Date: Mon, 04 Jun 2018 17:31:55 +0000
Message-ID: <41386.c394435565@nixpkgs.nixlore.dev>
In-Reply-To: <41386@nixpkgs.nixlore.dev>
References: <41386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41386#issuecomment-394435565
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, sorry guys. I'd already downloaded the patches to my store with `fetchurl`, and I guess `fetchpatch` just uses the same store locations, despite needing different hashes.

Is there a way to drop things from your store, to avoid this?
