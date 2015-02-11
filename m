From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python ecosystem improvements (placeholder issue)
Date: Wed, 11 Feb 2015 21:47:37 +0000
Message-ID: <1819.c73971772@nixpkgs.nixlore.dev>
In-Reply-To: <1819@nixpkgs.nixlore.dev>
References: <1819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1819#issuecomment-73971772
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this could be added under issues to resolve:
Import test for all derivations that add packages to site-packages folder. It would then be easier to detect if packages propagate all other packages needed for the basic import.

The test itself is very simple (python -c 'import matplotlib, pkg1, pkg2'), but it requires the correct environment to be set up after the build.
