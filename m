From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: Enable source patching, patch shebangs, patch versions, fix recursive dependencies runtime
Date: Mon, 10 Nov 2014 17:21:02 +0000
Message-ID: <4922.c62419302@nixpkgs.nixlore.dev>
In-Reply-To: <4922@nixpkgs.nixlore.dev>
References: <4922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4922#issuecomment-62419302
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah i can see the problem, patchSoruce is used. We should throw that out npm2nix, that is wrong way of doing things.
