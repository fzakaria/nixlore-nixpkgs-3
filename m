From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebkit: fixing build / reducing build log size
Date: Tue, 10 Sep 2019 16:53:29 +0000
Message-ID: <68434.c530026202@nixpkgs.nixlore.dev>
In-Reply-To: <68434@nixpkgs.nixlore.dev>
References: <68434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68434#issuecomment-530026202
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, accidentally linked build from another channel/branch: https://hydra.nixos.org/build/100465531/nixlog/1

This affects at least:
* nixpkgs.qt5.qtwebkit.x86_64-linux 
* nixpkgs.qt511.qtwebkit.x86_64-linux
* nixpkgs.qt512.qtwebkit.x86_64-linux 
* nixpkgs.qt59.qtwebkit.x86_64-linux 

And blocks quite a bunch of downstreams.
