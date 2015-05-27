From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: support insults (but don't enable by default)
Date: Wed, 27 May 2015 11:37:52 +0000
Message-ID: <8011.c105879528@nixpkgs.nixlore.dev>
In-Reply-To: <8011@nixpkgs.nixlore.dev>
References: <8011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8011#issuecomment-105879528
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not add this as a configurable option to the package? I would add
`insultsSupport` to the arguments there and then add some kind of option
to NixOS config to override this option in nixpkgs.
