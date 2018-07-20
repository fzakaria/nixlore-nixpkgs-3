From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.image-match: init at 1.1.2
Date: Fri, 20 Jul 2018 06:18:46 +0000
Message-ID: <43723.c406500305@nixpkgs.nixlore.dev>
In-Reply-To: <43723@nixpkgs.nixlore.dev>
References: <43723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43723#issuecomment-406500305
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. However that means dask is no longer needed in the package function in default.nix. I think you forgot to remove it.
