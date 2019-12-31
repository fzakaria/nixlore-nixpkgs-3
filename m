From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java: set an additional JAVA_HOME per major version
Date: Tue, 31 Dec 2019 09:34:54 +0000
Message-ID: <76699.c569897229@nixpkgs.nixlore.dev>
In-Reply-To: <76699@nixpkgs.nixlore.dev>
References: <76699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76699#issuecomment-569897229
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> something non-standard you should set in your environment, not in the nixpkgs derivations

It's definitely a niche use case, but a google search for `JAVA_8_HOME` shows it's not entirely unheard of

> I go though different nix-shell invocations to build against multiple JDKs

Yes, that is neater when possible. I have some builds that want to be able to find both JDK8 and JDK11 bootclasspaths during the same build (invocation/artifact), though, so that is where this would come in useful.
