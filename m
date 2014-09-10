From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideDerivation returns a derivation without .override capability
Date: Wed, 10 Sep 2014 20:48:20 +0000
Message-ID: <4017.c55180598@nixpkgs.nixlore.dev>
In-Reply-To: <4017@nixpkgs.nixlore.dev>
References: <4017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4017#issuecomment-55180598
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry... now I understand what you meant. Sure, we can make <derivation>.overrideDerivation instead, I just continued with the existing "API" of overrideDerivation.
