From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages: Use callPackage where possible
Date: Tue, 15 Sep 2015 07:00:09 +0000
Message-ID: <9869.c140299384@nixpkgs.nixlore.dev>
In-Reply-To: <9869@nixpkgs.nixlore.dev>
References: <9869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9869#issuecomment-140299384
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat pkgs.xorg is in the default scope, so callPackages would have to access the contents of pkgs.xorg before it is even imported.

@nckx I forgot to re-check the earlier ones, looks like that's the only one I missed.
