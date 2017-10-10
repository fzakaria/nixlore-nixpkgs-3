From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ofxhome: 0.3.1 -> 0.3.3
Date: Tue, 10 Oct 2017 05:55:53 +0000
Message-ID: <30263.rc143635291@nixpkgs.nixlore.dev>
In-Reply-To: <30263.patch.66fd7d2baad8@nixpkgs.nixlore.dev>
References: <30263@nixpkgs.nixlore.dev> <30263.patch.66fd7d2baad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30263#discussion_r143635291
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -24794,10 +24794,10 @@ EOF
>    };
>  
>    ofxhome = buildPythonPackage rec {

can you move this expression. See the header of this file.
