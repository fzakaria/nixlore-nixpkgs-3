From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: Enable source patching, patch shebangs, patch versions, fix recursive dependencies runtime
Date: Mon, 10 Nov 2014 17:27:54 +0000
Message-ID: <4922.c62420442@nixpkgs.nixlore.dev>
In-Reply-To: <4922@nixpkgs.nixlore.dev>
References: <4922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4922#issuecomment-62420442
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And it should be in patchPhase not some additonal magic function that tends to break.
