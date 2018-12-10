From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.tlslite-ng: init at 0.7.5, migrate tlslite references to it, delete tlslite
Date: Mon, 10 Dec 2018 12:28:33 +0000
Message-ID: <51664.c445798702@nixpkgs.nixlore.dev>
In-Reply-To: <51664@nixpkgs.nixlore.dev>
References: <51664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51664#issuecomment-445798702
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback. Personally I'd prefer to delete `tlslite` as well. As this change only affects master, I'd think we could delete it right away? People missing the package for their projects could be told (via the commit message), that they should use `tlslite-ng`. Or is there any mechanism like the deprecation warning for module options for packages?
