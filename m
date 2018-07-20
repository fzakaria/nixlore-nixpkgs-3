From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.image-match: init at 1.1.2
Date: Fri, 20 Jul 2018 02:16:12 +0000
Message-ID: <43723.c406468569@nixpkgs.nixlore.dev>
In-Reply-To: <43723@nixpkgs.nixlore.dev>
References: <43723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43723#issuecomment-406468569
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added dask to `buildInputs` instead of `propagatedBuildInputs`. This works, and was based on how `scikitimage` derivation was done.
