From: "Dehumanizer77" <Dehumanizer77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox guest fails with latest kernel. Missing ttm library.
Date: Fri, 20 Sep 2019 15:35:48 +0000
Message-ID: <65689.c533604215@nixpkgs.nixlore.dev>
In-Reply-To: <65689@nixpkgs.nixlore.dev>
References: <65689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65689#issuecomment-533604215
X-GitHub-Login: Dehumanizer77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the only way to work around this is not to use boot.kernelPackages = pkgs.linuxPackages_latest;
