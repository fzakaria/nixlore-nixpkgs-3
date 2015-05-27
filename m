From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: support insults (but don't enable by default)
Date: Wed, 27 May 2015 10:18:57 +0000
Message-ID: <8011.c105854062@nixpkgs.nixlore.dev>
In-Reply-To: <8011@nixpkgs.nixlore.dev>
References: <8011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8011#issuecomment-105854062
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly, this adds 1.6MB to sudo which is a bit much.

This probably belongs in `stdenv` anyway.
