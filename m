From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Wed, 16 Oct 2019 10:49:39 +0000
Message-ID: <43795.c542643393@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-542643393
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shmish111 I'm pretty sure that most projects I've compiled with static-haskell-nix use TH, so that should be no problem. I haven't looked in detail yet why, but I'm quite sure nix builds use GHC's `-dynamic-too` so they build both static and dynamic libs, of which (I think) TH loads the latter (but again I haven't checked the workings yet).
