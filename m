From: "9R" <9R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lhpapi: 1.0.14 -> 2.0.0
Date: Fri, 25 Dec 2026 08:07:58 +0000
Message-ID: <607094.c8060574546@nixpkgs.nixlore.dev>
In-Reply-To: <607094@nixpkgs.nixlore.dev>
References: <607094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607094#issuecomment-8060574546
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solely updating lhapi will break home-assistant-custom-component.hochwasserportal because of version incompatibility.

This alternative PR will update lhpapi & hochwasserportal to maintain compatibility: https://github.com/NixOS/nixpkgs/pull/607143
