From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.gdal broken on x86_64-darwin
Date: Thu, 01 Sep 2016 16:45:54 +0000
Message-ID: <18194.c244139638@nixpkgs.nixlore.dev>
In-Reply-To: <18194@nixpkgs.nixlore.dev>
References: <18194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18194#issuecomment-244139638
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running `nix-build -A pythonPackages.ansible2` locally, and it is pulling django. Then, I suppose that the commit responsible for the build breakage wold be 37ad0f8e6a9830acda2e4af417b7f8fd386a861d

I am trying to figure out why django is necessary to build ansible…
