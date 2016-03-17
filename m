From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `haskellPackages.OpenGLRaw` fails to compile on darwin
Date: Thu, 17 Mar 2016 19:24:25 +0000
Message-ID: <13151.c198045612@nixpkgs.nixlore.dev>
In-Reply-To: <13151@nixpkgs.nixlore.dev>
References: <13151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13151#issuecomment-198045612
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Thanks. I was expecting Nix to somehow obtain OpenGL framework; but I now I see that even if it can, it can be tricky to make that framework available to `ld` on some haskell packages.

I guess I have to install Xcode to my machine :(.

I'm closing this issue, since you think it is expected.
