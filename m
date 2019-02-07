From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgitPrivate does not construct reproducible derivation
Date: Thu, 07 Feb 2019 19:34:46 +0000
Message-ID: <45694.c461565948@nixpkgs.nixlore.dev>
In-Reply-To: <45694@nixpkgs.nixlore.dev>
References: <45694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45694#issuecomment-461565948
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a fixed-output derivation, so it shouldn't matter if it is impure. Can we close this?
