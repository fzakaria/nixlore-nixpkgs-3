From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sweethome3d impure? copied package don't work
Date: Mon, 12 Aug 2019 18:06:30 +0000
Message-ID: <66471.c520532955@nixpkgs.nixlore.dev>
In-Reply-To: <66471@nixpkgs.nixlore.dev>
References: <66471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66471#issuecomment-520532955
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, looks like be some kind of impurity. It runs on my NixOS 19.03 system, both from the stable and unstable channels. And I did the "nix run" thing you said and it works there too (I'm not sure how much isolation `nix run` gives, apparently not enough).
