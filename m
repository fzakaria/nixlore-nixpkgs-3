From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add overrideDerivation to makeOverridable. Closes #4017
Date: Mon, 22 Sep 2014 09:06:28 +0000
Message-ID: <4033.c56346962@nixpkgs.nixlore.dev>
In-Reply-To: <4033@nixpkgs.nixlore.dev>
References: <4033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4033#issuecomment-56346962
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1. @edolstra as far as I understand `.override` doesn't provide a way to override `src` attribute on derivation itself so `overrideDerivation` is useful.
