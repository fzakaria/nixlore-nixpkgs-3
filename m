From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix darwin bootstrapping
Date: Sun, 24 Feb 2019 10:54:27 +0000
Message-ID: <56291.c466763054@nixpkgs.nixlore.dev>
In-Reply-To: <56291@nixpkgs.nixlore.dev>
References: <56291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56291#issuecomment-466763054
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a fan of conditional patches, but I could make this a darwin only change if we don't want to rebuild linux packages on staging-next right now.
