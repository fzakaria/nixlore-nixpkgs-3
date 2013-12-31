From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add fastcgi Haskell package
Date: Tue, 31 Dec 2013 20:10:45 +0000
Message-ID: <1435.c31409492@nixpkgs.nixlore.dev>
In-Reply-To: <1435@nixpkgs.nixlore.dev>
References: <1435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1435#issuecomment-31409492
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti  I've gotten several emails:
'''
Hi,

The status of Hydra job nixpkgs:trunk:haskellPackages_ghc763_profiling.fastcgi.i686-linux is "Dependency failed".  For details, see

  http://hydra.nixos.org/build/7570864

Go forth and fix it.
'''
It seems the problem is in the ghc build (but if I'm reading that wrong, let me know). Should I remove the affected platforms from the package or just wait?
