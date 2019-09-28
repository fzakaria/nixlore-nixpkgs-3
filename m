From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build python37.pytorchWithCuda with nix-build
Date: Sat, 28 Sep 2019 03:03:24 +0000
Message-ID: <69604.c536147416@nixpkgs.nixlore.dev>
In-Reply-To: <69604@nixpkgs.nixlore.dev>
References: <69604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69604#issuecomment-536147416
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git bisect` points to f7e28bf5d8181926e600a222cb70180519d09726 “Split buildPythonPackage into setup hooks” (#64997, rebased and merged in #68244) as the first bad commit. @FRidh any thoughts?
