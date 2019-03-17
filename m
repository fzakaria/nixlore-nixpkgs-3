From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffsend: init at 0.2.36
Date: Sun, 17 Mar 2019 21:57:22 +0000
Message-ID: <57776.c473719060@nixpkgs.nixlore.dev>
In-Reply-To: <57776@nixpkgs.nixlore.dev>
References: <57776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57776#issuecomment-473719060
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   failed to fetch `https://github.com/rust-lang/crates.io-index`
> Caused by:
>   [16/-1] unexpected return value from ssl handshake -9808

Is this an indication that with `sandbox` on Darwin we need `cacert` too?
