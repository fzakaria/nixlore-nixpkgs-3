From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add fastcgi Haskell package
Date: Wed, 01 Jan 2014 14:07:53 +0000
Message-ID: <1435.c31423398@nixpkgs.nixlore.dev>
In-Reply-To: <1435@nixpkgs.nixlore.dev>
References: <1435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1435#issuecomment-31423398
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The i686-linux build of GHC 7.6.3 failed because the build machine ran out of memory. This means that Hydra currently cannot compile any Haskell packages for that platform. There's nothing we can do; someone with Hydra administrator privileges would have to restart that build.
