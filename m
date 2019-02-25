From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HiDPI support
Date: Mon, 25 Feb 2019 11:03:06 +0000
Message-ID: <12345.c466969893@nixpkgs.nixlore.dev>
In-Reply-To: <12345@nixpkgs.nixlore.dev>
References: <12345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12345#issuecomment-466969893
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've created a PR (#56337) adding a rudimentary mechanism for detecting high-DPI framebuffers in nixos-generate-config and setting an appropriate font.
