From: "stephane-rolland" <stephane-rolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Thu, 30 May 2019 21:50:26 +0000
Message-ID: <29661.c497498690@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-497498690
X-GitHub-Login: stephane-rolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl yep. 
Anyway, I have also checked artifically adding the glibc dev include to the path: `$ export PATH=$PATH:/nix/store/f3l...../glibc-...-dev/include` and `cling` does not behave any better. 

Your suggestion seems the most promising. But the feedback loop for trying is not short, it takes more than one hour to compile on my machine :-)
