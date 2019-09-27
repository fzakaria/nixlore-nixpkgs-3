From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 16.0.5 -> 17.0.0
Date: Fri, 27 Sep 2019 09:47:30 +0000
Message-ID: <69636.c535872233@nixpkgs.nixlore.dev>
In-Reply-To: <69636@nixpkgs.nixlore.dev>
References: <69636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69636#issuecomment-535872233
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It currently breaks my installation as the apps won't work anymore.
Of every active app `.../appinfo/info.xml` `min-version` needs to be at lest 16 - doesn't work if it 17.
