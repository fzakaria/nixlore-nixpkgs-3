From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox-image module: add virtualBoxImage
Date: Sun, 21 Aug 2016 19:48:51 +0000
Message-ID: <17587.c241277650@nixpkgs.nixlore.dev>
In-Reply-To: <17587@nixpkgs.nixlore.dev>
References: <17587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17587#issuecomment-241277650
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we should have instead one derivation that generates `ova` and `virtualBoxImage`. Otherwise we're building the image twice.
