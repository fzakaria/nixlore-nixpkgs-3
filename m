From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: Add oneOf, extension of either to a list of types
Date: Fri, 09 Aug 2019 07:41:53 +0000
Message-ID: <65728.c519816354@nixpkgs.nixlore.dev>
In-Reply-To: <65728@nixpkgs.nixlore.dev>
References: <65728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65728#issuecomment-519816354
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also looks like `attrsOf x` should have an override `attrsOf [ x y z ] = attrsOf (oneOf [ x y z ])`
