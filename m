From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: implement the (re)mount logic in rust in nixos-init and improve mutable state behaviour
Date: Fri, 25 Dec 2026 16:50:11 +0000
Message-ID: <533343.c8071539503@nixpkgs.nixlore.dev>
In-Reply-To: <533343@nixpkgs.nixlore.dev>
References: <533343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533343#issuecomment-8071539503
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put up the pure rewrite in https://github.com/NixOS/nixpkgs/pull/607292.
That gives us the non controversial parts while I continue looking for a better way to handle the mutable behaviour.

Cc @RaitoBezarius @RossSmyth
