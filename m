From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java: set an additional JAVA_HOME per major version
Date: Mon, 20 Apr 2020 10:18:10 +0000
Message-ID: <76699.c616452749@nixpkgs.nixlore.dev>
In-Reply-To: <76699@nixpkgs.nixlore.dev>
References: <76699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76699#issuecomment-616452749
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you introduce JAVA_?_HOME into nix derivations, then you create another de-facto standard only for nixpkgs

I agree that's not great, though https://www.google.com/search?client=firefox-b-d&q=JAVA_8_HOME suggests it's already not entirely unheard of. 

It's exotic, though, I agree - if there were some more widely used approach that would certainly be my preference.

> Or is there any formal/generally accepted standard for handling multiple JDKs in one build?

Not as far as I know.
