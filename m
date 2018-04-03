From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 0.8.0 -> 0.8.3
Date: Tue, 03 Apr 2018 18:10:05 +0000
Message-ID: <35225.c378344543@nixpkgs.nixlore.dev>
In-Reply-To: <35225@nixpkgs.nixlore.dev>
References: <35225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35225#issuecomment-378344543
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently version 0.9.0 from crates.io is needed in order to use nest.pijul.com due to a format change. I used carnix to be able to build it on nix, not sure what's the best way to proceed. I'm hoping for an official 0.9.0 release soon.
