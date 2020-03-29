From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pxe: init (WIP, do not merge)
Date: Sun, 29 Mar 2020 17:57:50 +0000
Message-ID: <83443.c605675154@nixpkgs.nixlore.dev>
In-Reply-To: <83443@nixpkgs.nixlore.dev>
References: <83443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83443#issuecomment-605675154
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bbigras your error smells like it should be fixed by https://github.com/NixOS/nixpkgs/pull/83598 - you had a stray `vde*.ctl` in your nixpkgs checkout.
