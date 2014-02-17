From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.digestiveFunctors: Do not jailbreak
Date: Mon, 17 Feb 2014 14:04:13 +0000
Message-ID: <1762.c35283966@nixpkgs.nixlore.dev>
In-Reply-To: <1762@nixpkgs.nixlore.dev>
References: <1762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1762#issuecomment-35283966
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tend to leave the jailbreaks in place because (a) I don't think any harm can come from it and (b) it has been my experience that a package that required jailbreaking in the past is likely to require it again in the future. Having the jailbreak in place already makes the lives of those trying to update the package easier, IMHO.
