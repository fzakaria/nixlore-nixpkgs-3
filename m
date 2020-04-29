From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc - statically linked closure-size
Date: Wed, 29 Apr 2020 09:26:45 +0000
Message-ID: <34376.c621089894@nixpkgs.nixlore.dev>
In-Reply-To: <34376@nixpkgs.nixlore.dev>
References: <34376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34376#issuecomment-621089894
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is going to be a regression should pandoc add another one of these, so it’s at best solved temporarily. We don’t test for closure size regressions and I don’t know how we could in the first place.
