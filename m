From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add an entry to eclipses for scala-ide
Date: Thu, 27 Aug 2015 07:31:11 +0000
Message-ID: <6760.c135320640@nixpkgs.nixlore.dev>
In-Reply-To: <6760@nixpkgs.nixlore.dev>
References: <6760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6760#issuecomment-135320640
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR could be closed. There is a derivation named `eclipse-scala_sdk-4.0.0` now. It is a bit out of date, though. If you want a more recent Scala-IDE I would suggest to use `eclipse-platform` package and add the `scala` plugin as described in the [nixpkgs manual](https://nixos.org/nixpkgs/manual/#sec-eclipse). I believe this has pretty much everything from Scala-IDE except the branding.
