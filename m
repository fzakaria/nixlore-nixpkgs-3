From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups service: Automatically detect Gutenprint in drivers
Date: Thu, 24 Aug 2017 00:13:03 +0000
Message-ID: <28423.c324496854@nixpkgs.nixlore.dev>
In-Reply-To: <28423@nixpkgs.nixlore.dev>
References: <28423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28423#issuecomment-324496854
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep! Let's just keep backwards compatibility -- add the option as removed to `nixos/modules/rename.nix` with a description of what one needs to do now (add `gutenprint` to drivers).
