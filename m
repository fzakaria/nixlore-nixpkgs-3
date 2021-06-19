From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: exclude all makeScope attributes from splicedPackagesWithXorg
Date: Sat, 19 Jun 2021 02:44:35 +0000
Message-ID: <68525.c864344585@nixpkgs.nixlore.dev>
In-Reply-To: <68525@nixpkgs.nixlore.dev>
References: <68525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68525#issuecomment-864344585
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nspin I am sorry I never replied. some people do have `callPackage ` as one of their parameters of the function being `callPackage`d, so I am not sure the latter two are what we want, but it was certainly good to think about.
