From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [19.03] buildPythonPackage/buildPythonApplication no longer provides pip nor other CLI executables in buildInputs or propagatedBuildInputs
Date: Fri, 26 Apr 2019 05:19:14 +0000
Message-ID: <60243.c486929207@nixpkgs.nixlore.dev>
In-Reply-To: <60243@nixpkgs.nixlore.dev>
References: <60243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60243#issuecomment-486929207
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be related: https://github.com/NixOS/nixpkgs/issues/28325

But that issue hasn't been closed yet. Does that mean that change has already been applied to the python utilities in Nix but not to `mkDerivation` by default?
