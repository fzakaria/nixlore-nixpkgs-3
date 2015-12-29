From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages documentation recursive dependency example simplification
Date: Tue, 29 Dec 2015 16:02:23 +0000
Message-ID: <11101.c167820110@nixpkgs.nixlore.dev>
In-Reply-To: <11101@nixpkgs.nixlore.dev>
References: <11101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11101#issuecomment-167820110
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I missed that you are using the idiom in nearly every example.

Then what’s missing is probably an explanation of the idiom. The only place I‘ve found is in the description of pkgs.overridePackages; maybe a more in-depth description at the beginning of the haskell section?
