From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.splot fails to build
Date: Fri, 23 Oct 2015 08:54:53 +0000
Message-ID: <10519.c150517651@nixpkgs.nixlore.dev>
In-Reply-To: <10519@nixpkgs.nixlore.dev>
References: <10519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10519#issuecomment-150517651
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see any reason to assume that Nixpkgs might cause that error, so it's probably best to report it upstream. IMHO, the package can't cope with recent versions of `bytestring-builder`.
