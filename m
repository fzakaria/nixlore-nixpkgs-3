From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellngPackages.webkitgtk3 build failure
Date: Tue, 31 Mar 2015 15:54:48 +0000
Message-ID: <7108.c88141206@nixpkgs.nixlore.dev>
In-Reply-To: <7108@nixpkgs.nixlore.dev>
References: <7108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7108#issuecomment-88141206
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea why the Haskell package is unhappy about the webkit library we pass. I know little about that stuff, I'm afraid.

@abbradar has some fixes that relate to webkit in https://github.com/NixOS/nixpkgs/pull/7063; maybe those will help?
