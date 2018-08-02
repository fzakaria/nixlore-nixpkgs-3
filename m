From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package duplicate dependencies and overriding nixpkgs pkgs
Date: Thu, 02 Aug 2018 04:54:14 +0000
Message-ID: <44255.c409805325@nixpkgs.nixlore.dev>
In-Reply-To: <44255@nixpkgs.nixlore.dev>
References: <44255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44255#issuecomment-409805325
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that you can use `pkgs.path`. This was not recommended due to double imports. But appears to be the only way to propagate pkgs itself.
