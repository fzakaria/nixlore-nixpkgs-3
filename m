From: "quasicomputational" <quasicomputational@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell deps that use backpack get mangled
Date: Mon, 13 Aug 2018 08:17:52 +0000
Message-ID: <40128.c412442324@nixpkgs.nixlore.dev>
In-Reply-To: <40128@nixpkgs.nixlore.dev>
References: <40128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40128#issuecomment-412442324
X-GitHub-Login: quasicomputational
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages that only use mixins for hiding/renaming modules are also broken, even if they don't use backpack itself (i.e., no signatures).
