From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancement: declaratively specify gcroots in NixOS
Date: Sat, 06 Jan 2018 16:39:28 +0000
Message-ID: <33486.c355758648@nixpkgs.nixlore.dev>
In-Reply-To: <33486@nixpkgs.nixlore.dev>
References: <33486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33486#issuecomment-355758648
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what you want is `system.extraDependencies`.
