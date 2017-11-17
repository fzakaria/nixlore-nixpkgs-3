From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto fonts and tools: update to newer tagged releases
Date: Fri, 17 Nov 2017 23:46:05 +0000
Message-ID: <31543.rc151814701@nixpkgs.nixlore.dev>
In-Reply-To: <31543.rc150402388@nixpkgs.nixlore.dev>
References: <31543@nixpkgs.nixlore.dev> <31543.rc150402388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31543#discussion_r151814701
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10985,14 +10985,14 @@ in {
>    };
>  
>    nototools = buildPythonPackage rec {

Done - actually not to that specific location because it's not a library, it's a set of scripts used to assemble one specific font family - but done.
