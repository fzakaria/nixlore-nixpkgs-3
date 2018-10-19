From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia_x11: 390.87 -> 410.66
Date: Fri, 19 Oct 2018 11:13:51 +0000
Message-ID: <48661.c431329332@nixpkgs.nixlore.dev>
In-Reply-To: <48661@nixpkgs.nixlore.dev>
References: <48661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48661#issuecomment-431329332
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated the commit:

Some packages reference the default `nvidia_x11` package directly. 
e.g. https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L921
and https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L11493

So `nvidia_x11` should evaluate to the latest stable driver package for the platform I think.
