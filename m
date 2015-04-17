From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Switch the default Haskell package set to GHC 7.10.1.
Date: Fri, 17 Apr 2015 23:48:00 +0000
Message-ID: <7037.c94099922@nixpkgs.nixlore.dev>
In-Reply-To: <7037@nixpkgs.nixlore.dev>
References: <7037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7037#issuecomment-94099922
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar, the `transformers-compat` library needs `mtl` as an additional build input when built in "three" mode. 0a0d97f71db3881c95c93e8dbe08bb87e397dc7e fixes that. Thanks for the bug report!
