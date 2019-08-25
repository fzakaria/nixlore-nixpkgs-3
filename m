From: "zhangyoufu" <zhangyoufu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UniFi Controller stopped after restoring from backup
Date: Sun, 25 Aug 2019 16:13:33 +0000
Message-ID: <67451.c524642482@nixpkgs.nixlore.dev>
In-Reply-To: <67451@nixpkgs.nixlore.dev>
References: <67451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67451#issuecomment-524642482
X-GitHub-Login: zhangyoufu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/666b291d193145735a3fed6514aa009ae04efdc7/nixos/modules/services/networking/unifi.nix#L175-L182
Need `Restart=` directive
