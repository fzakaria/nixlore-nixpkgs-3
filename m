From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot override options with type of `attrs`
Date: Sun, 25 Dec 2022 14:59:51 +0000
Message-ID: <85508.c1364694400@nixpkgs.nixlore.dev>
In-Reply-To: <85508@nixpkgs.nixlore.dev>
References: <85508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85508#issuecomment-1364694400
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `attrsOf anything` works, but for me it causes infinite recursion if you reference different values of the attrs in one config section.

EDIT: Needs types.lazyAttrsOf
