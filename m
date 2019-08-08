From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CNVkit: init 0.9.6
Date: Thu, 08 Aug 2019 21:51:44 +0000
Message-ID: <64321.c519700915@nixpkgs.nixlore.dev>
In-Reply-To: <64321@nixpkgs.nixlore.dev>
References: <64321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64321#issuecomment-519700915
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's odd, numpy is a listed dependency, and in any case that's pandas throwing the error and numpy should be a dependency of pandas. This error isn't present in my branch but is when building with nix-review; I'll see if I can track down the commit that broke pandas.
