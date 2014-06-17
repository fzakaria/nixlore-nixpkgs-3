From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idris requires jailbreak
Date: Tue, 17 Jun 2014 21:00:01 +0000
Message-ID: <3000.c46364524@nixpkgs.nixlore.dev>
In-Reply-To: <3000@nixpkgs.nixlore.dev>
References: <3000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3000#issuecomment-46364524
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not in favour of jailbreaking idris. It's quite delicate and has been broken (at runtime, build working fine) by automatically updated dependencies in the past. Overriding certain explicit dependencies (manual sed on cabal file) or bringing back older versions of dependencies is favoured over wholemeal jailbreak for idris.

I wish I could be of more help fixing/testing this on master, but I force myself to stay on stable (14.04 + backports for stuff I really know/use) for this cycle, to get some feeling on how that turns out.

I'm on idris 0.9.13.1 using the default 14.04 haskell packages. Only override is llvm-general-3.3.8.2 (14.04 default is 3.4).
