From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive-new: fix wrong xdvi md5.run
Date: Tue, 02 Aug 2016 19:35:11 +0000
Message-ID: <17347.c237017849@nixpkgs.nixlore.dev>
In-Reply-To: <17347@nixpkgs.nixlore.dev>
References: <17347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17347#issuecomment-237017849
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what the cause is of the hash change

Could it have been broken for a while and no one noticed since xdvi is disabled by default (https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/typesetting/tex/texlive-new/bin.nix#L82) ?
