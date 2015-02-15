From: "ryansuchocki" <ryansuchocki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add microscheme
Date: Sun, 15 Feb 2015 16:28:52 +0000
Message-ID: <6342.c74424204@nixpkgs.nixlore.dev>
In-Reply-To: <6342@nixpkgs.nixlore.dev>
References: <6342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6342#issuecomment-74424204
X-GitHub-Login: ryansuchocki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify: avr-gcc and avrdude are not necessary to build microscheme, but they are necessary to use it. (Without them, microscheme will just compile programs to assembly.) They should definitely be prerequisites for any microscheme package.

Sorry about the unstable stable binaries!
