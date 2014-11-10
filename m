From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: Enable source patching, patch shebangs, patch versions, fix recursive dependencies runtime
Date: Mon, 10 Nov 2014 23:35:35 +0000
Message-ID: <4922.c62476596@nixpkgs.nixlore.dev>
In-Reply-To: <4922@nixpkgs.nixlore.dev>
References: <4922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4922#issuecomment-62476596
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok first, let's find out what was the case with multiple sources, i can see in npm2nix code that there is such scenario, but what is it used for. I guess in that case both sources are extracted, but i would guess they are installed separatelly?
