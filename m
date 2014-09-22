From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-libmpd: bump to 0.9.0.1
Date: Mon, 22 Sep 2014 12:00:58 +0000
Message-ID: <4190.c56362938@nixpkgs.nixlore.dev>
In-Reply-To: <4190@nixpkgs.nixlore.dev>
References: <4190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4190#issuecomment-56362938
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't mix the file names `0.8.0.5.nix` and `default.nix` in one directory. If there is only one version, then it should be called `default.nix`. Otherwise, both packages should use their respective version number as file name.

Also, please follow the conventions in `haskell-packages.nix`: There is one attribute per versioned expression, and there is one unversioned attribute that refers to the latest stable version of the package.
