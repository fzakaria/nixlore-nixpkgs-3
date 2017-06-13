From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: fix closure size on OSX
Date: Tue, 13 Jun 2017 13:15:18 +0000
Message-ID: <26550.c308111594@nixpkgs.nixlore.dev>
In-Reply-To: <26550@nixpkgs.nixlore.dev>
References: <26550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26550#issuecomment-308111594
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dang!, yeah, it only works if justStaticExecutables is also ran over it

i'm not sure if anything can be done about that, things like libHSpurescript-0.11.5-ELQ93PZ2tNq8ropwfk7fQs-ghc8.0.2.dylib are referencing ghc
