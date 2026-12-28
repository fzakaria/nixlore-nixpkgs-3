From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonMetadataCheckHook: list installed module on failure
Date: Mon, 28 Dec 2026 08:13:59 +0000
Message-ID: <608179.c8143924668@nixpkgs.nixlore.dev>
In-Reply-To: <608179@nixpkgs.nixlore.dev>
References: <608179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608179#issuecomment-8143924668
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The version number is noise, isn't it?
> 
> How about we print the same information if there is a version mismatch? In that case it is pretty useful.

So the check applies to pname _and_ version? Then another option is to print both for the Nix expr and the *.whl metadata. (What I find odd is to only print the version info from the package metadata and not from the Nix expr. I'd like to see the things that get compared, but not more.)
