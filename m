From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: stop pre-pending "haskell-" to package names
Date: Sun, 30 Aug 2015 17:31:38 +0000
Message-ID: <9538.c136162005@nixpkgs.nixlore.dev>
In-Reply-To: <9538@nixpkgs.nixlore.dev>
References: <9538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9538#issuecomment-136162005
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: Isn't the reason that haskell packages are invisible to normal nix-env operations because nix is too slow to handle all those packages? If/when nix becomes fast enough, is the plan to re-introduce the "haskell-" prefix then?
