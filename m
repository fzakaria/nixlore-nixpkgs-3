From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The pythonFull vs. python distinction causes (me) a lot of pain
Date: Thu, 06 Oct 2016 16:24:14 +0000
Message-ID: <19255.c252014711@nixpkgs.nixlore.dev>
In-Reply-To: <19255@nixpkgs.nixlore.dev>
References: <19255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19255#issuecomment-252014711
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libX11` indirectly depends on Python 2.7 and so we get a circular dependency. If I am correct it is only a build-time dependency, so I suggest keeping a `x11Support` parameter as well.
