From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document `allowUnfreePredicate` in NixPkgs manual
Date: Wed, 22 Oct 2014 20:17:33 +0000
Message-ID: <4389.c60147964@nixpkgs.nixlore.dev>
In-Reply-To: <4389@nixpkgs.nixlore.dev>
References: <4389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4389#issuecomment-60147964
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should not advertise writing functions in NixOS modules, for sake of simplicity!
Can we add options such as "allowUnfreePrefixes", which would produce such function and keep the documentation of this function in the code?
