From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java: set an additional JAVA_HOME per major version
Date: Mon, 30 Dec 2019 17:54:55 +0000
Message-ID: <76699.c569748338@nixpkgs.nixlore.dev>
In-Reply-To: <76699@nixpkgs.nixlore.dev>
References: <76699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76699#issuecomment-569748338
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd argue this is something non-standard you should set in your environment, not in the nixpkgs derivations. But I am open to discussions. I have never had to use variables like these (I go though different `nix-shell` invocations to build against multiple JDKs).
