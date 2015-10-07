From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: NixOS for an OpenStack CI?
Date: Wed, 07 Oct 2015 11:24:29 +0000
Message-ID: <10268.c146160164@nixpkgs.nixlore.dev>
In-Reply-To: <10268@nixpkgs.nixlore.dev>
References: <10268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10268#issuecomment-146160164
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I doubt you'll have any good answers on such general question. I'd recommend you get at least one developer experienced with OpenStack and one with Nix and evaluate how much work would be needed to setup such infrastructure.

We've proved so far we can package most of the software easily, but sometimes the build ecosystems make things harder to isolate, which just means more time needs to be spend decoupling bits and pieces.
