From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Tue, 21 Oct 2014 21:20:11 +0000
Message-ID: <2689.c60000688@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-60000688
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.4 came with Haddock 2.10. 0.14 is so stupidly old that it's scary, I have no idea where it could possibly be coming from. I want to say that due to some ass-backwards version bound stuff on Hackage, somewhere on Darwin it grabs 0.14 but I made Haddock releases since with proper bounds from the get-go so that seems very unlikely to me.
