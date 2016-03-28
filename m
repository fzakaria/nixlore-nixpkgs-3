From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-unfree: Cannot build with kernel 4.{2, 3}
Date: Mon, 28 Mar 2016 10:13:46 +0000
Message-ID: <9903.c202332656@nixpkgs.nixlore.dev>
In-Reply-To: <9903@nixpkgs.nixlore.dev>
References: <9903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9903#issuecomment-202332656
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd test https://github.com/NixOS/nixpkgs/pull/12090 (OSS drivers) and https://github.com/NixOS/nixpkgs/pull/13749 (fglrx). I don't have an ATI so not sure how to enable those. OSS should work out of the box, while fglrx probably needs some tweaking
