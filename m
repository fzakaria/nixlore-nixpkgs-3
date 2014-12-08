From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package for the Polari IRC app
Date: Mon, 08 Dec 2014 16:02:39 +0000
Message-ID: <5264.c66137216@nixpkgs.nixlore.dev>
In-Reply-To: <5264@nixpkgs.nixlore.dev>
References: <5264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5264#issuecomment-66137216
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically our pkgconfig is not passing cflags of Requires.private due to our patch, I think. Using Requires shouldn't hurt in our case.
