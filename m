From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.haskellPlatform does not ghc-pkg check ?
Date: Sat, 22 Mar 2014 11:33:48 +0000
Message-ID: <1987.c38349131@nixpkgs.nixlore.dev>
In-Reply-To: <1987@nixpkgs.nixlore.dev>
References: <1987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1987#issuecomment-38349131
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might, depending on your choice of libraries. You can always use `ghcWithLibrariesOld` if you don't care about collisions.
