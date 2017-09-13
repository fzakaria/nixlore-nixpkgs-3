From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest (pytest_30 and pytest_32) fail to build on Python 3.5
Date: Wed, 13 Sep 2017 09:46:19 +0000
Message-ID: <29301.c329116377@nixpkgs.nixlore.dev>
In-Reply-To: <29301@nixpkgs.nixlore.dev>
References: <29301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29301#issuecomment-329116377
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean with that? If you indeed get `/nix/store/kkq8ycn3s46ns6r7npd3yxl43kcdh2i2-python3.5-pytest-3.2.1`, then there is no issue here in Nixpkgs, but then you were having a modified Nixpkgs yourself, possibly using overlays or other overrides.

Because I cannot reproduce your issue I am closing this.
