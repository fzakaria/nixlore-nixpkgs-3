From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-lua: substitute lua+lfs for interpreter, fix lfs
Date: Sat, 21 Sep 2019 12:35:25 +0000
Message-ID: <68920.c533794676@nixpkgs.nixlore.dev>
In-Reply-To: <68920@nixpkgs.nixlore.dev>
References: <68920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68920#issuecomment-533794676
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay. I think we better wrap `LUA_CPATH` ourselves instead of using `withPackages`; would you mind trying https://github.com/marsam/nixpkgs/commit/27b119f92cc? this also fix an issue with darwin https://github.com/NixOS/nixpkgs/issues/23018
