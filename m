From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.imgaug doesn't build due to missing dependencies
Date: Mon, 19 Aug 2019 04:19:26 +0000
Message-ID: <61936.c522405708@nixpkgs.nixlore.dev>
In-Reply-To: <61936@nixpkgs.nixlore.dev>
References: <61936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61936#issuecomment-522405708
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/aleju/imgaug/issues/379#issuecomment-520987731 if we patch the package to refer to the official opencv bindings then everything should work.
