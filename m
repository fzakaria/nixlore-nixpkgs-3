From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package ruby-debug-ide
Date: Tue, 31 Mar 2020 02:05:21 +0000
Message-ID: <83779.c606353653@nixpkgs.nixlore.dev>
In-Reply-To: <83779@nixpkgs.nixlore.dev>
References: <83779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83779#issuecomment-606353653
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, you can inspect the resulting derivation with `nix show-derivation` or you can try printing it with a pre or a post phase or somesuch.

`show-derivation` will take an output path as an argument, you don't have to figure out the `.drv` (though you can just get it from nix repl)

- I think.
