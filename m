From: "akaWolf" <akaWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing qt{4,5}SDK
Date: Wed, 19 Aug 2015 18:21:51 +0000
Message-ID: <9342.c132731707@nixpkgs.nixlore.dev>
In-Reply-To: <9342@nixpkgs.nixlore.dev>
References: <9342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9342#issuecomment-132731707
X-GitHub-Login: akaWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor, from my point of view, the overall functionality is preserved. You are still can use qt{4,5}[Full], just not as qt{4,5}SDK.qt, but as qt{4,5}[Full].
If someone want to mix Qt Creator and Qt framework, he can write own .nix realization of that.
