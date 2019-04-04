From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 04 Apr 2019 02:59:28 +0000
Message-ID: <43795.c479731331@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-479731331
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Results of my experiment with `-ffunction-sections`: [Results commit](https://github.com/nh2/static-haskell-nix/commit/83032ba7feee1871035df44d40e6b38070a57e98)

* 3 static Haskell executables (`stack`, `shellcheck`, `pandoc`) I tried did not benefit at all from adding it, one did (`xmonad` shrunk from 3.2 MB to 3 MB).

I've also uploaded the results of this build (pinned nixpkgs linked) to the cachix in case other people want to tinker more with this approach.
