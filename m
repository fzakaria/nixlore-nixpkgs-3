From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.image-match: init at 1.1.2
Date: Thu, 19 Jul 2018 07:59:16 +0000
Message-ID: <43723.c406189718@nixpkgs.nixlore.dev>
In-Reply-To: <43723@nixpkgs.nixlore.dev>
References: <43723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43723#issuecomment-406189718
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I have done that now by removing the elasticsearch requirement from the setup.py. Tests still will fail due to the lack of elasticsearch, but at least this is more robust.

Note that I noticed that I have to actually add in the dask dependency for some reason. I wonder if it is meant to be a propagated dependency or only a `buildInput`?
