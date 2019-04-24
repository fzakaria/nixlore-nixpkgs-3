From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: make machine configuration configurable
Date: Wed, 24 Apr 2019 19:44:42 +0000
Message-ID: <59225.c486398003@nixpkgs.nixlore.dev>
In-Reply-To: <59225@nixpkgs.nixlore.dev>
References: <59225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59225#issuecomment-486398003
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could either revert this pr or remove the "or" case here:

https://github.com/NixOS/nixpkgs/blob/staging/pkgs/build-support/cc-wrapper/default.nix#L323

to prevent this from breaking things
