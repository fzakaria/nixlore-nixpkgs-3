From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spectral: broken in nixos-unstable, can't build - can't find `olm`
Date: Tue, 14 Jan 2020 05:47:21 +0000
Message-ID: <77034.c574013005@nixpkgs.nixlore.dev>
In-Reply-To: <77034@nixpkgs.nixlore.dev>
References: <77034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77034#issuecomment-574013005
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it was indeed that olm needed some cmake attention. @dtzWill fixed it up in:  https://github.com/NixOS/nixpkgs/pull/76767
