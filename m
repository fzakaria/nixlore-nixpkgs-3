From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java: set an additional JAVA_HOME per major version
Date: Mon, 20 Apr 2020 10:07:57 +0000
Message-ID: <76699.c616447456@nixpkgs.nixlore.dev>
In-Reply-To: <76699@nixpkgs.nixlore.dev>
References: <76699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76699#issuecomment-616447456
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you introduce JAVA_?_HOME into nix derivations, then you create another de-facto standard only for nixpkgs. If this is not a standard respected by java but something which completely depends on how you handle it in a specific build, then I think, this should be set only for this build. Or is there any formal/generally accepted standard for handling multiple JDKs in one build?
