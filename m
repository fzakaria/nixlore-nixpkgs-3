From: "ryandesign" <ryandesign@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing __sincos header on macOS
Date: Fri, 04 Oct 2019 11:17:02 +0000
Message-ID: <31725.c538356259@nixpkgs.nixlore.dev>
In-Reply-To: <31725@nixpkgs.nixlore.dev>
References: <31725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31725#issuecomment-538356259
X-GitHub-Login: ryandesign
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think our math.h is from like 10.7, because Apple stopped releasing libm after that. Is it possible that `__sincos` was added since then?

`__sincos` was added to math.h in 10.9.
