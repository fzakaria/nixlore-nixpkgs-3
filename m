From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfire: fix service expression
Date: Wed, 19 Oct 2016 15:07:19 +0000
Message-ID: <19453.c254841702@nixpkgs.nixlore.dev>
In-Reply-To: <19453@nixpkgs.nixlore.dev>
References: <19453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19453#issuecomment-254841702
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz Good call!  I missed the 'with' expression.

I've updated the PR to include just the `pkgs.` qualifier for openfire.
