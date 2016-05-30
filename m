From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs is increasing with each Haskell LTS release for 400+ Kb
Date: Mon, 30 May 2016 15:04:47 +0000
Message-ID: <14897.c222510832@nixpkgs.nixlore.dev>
In-Reply-To: <14897@nixpkgs.nixlore.dev>
References: <14897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14897#issuecomment-222510832
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could `builtins.fetchTarball` be used here? Then we could have a separate job for haskell packages and people could still get LTS packages.

We would need to be very careful introducing new fetchTarball calls, but I think this could be an exception.

cc @peti
