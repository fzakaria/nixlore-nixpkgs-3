From: "Warbo" <Warbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't nest ghcWithPackages environments
Date: Sat, 10 Sep 2016 21:52:10 +0000
Message-ID: <13011.c246143756@nixpkgs.nixlore.dev>
In-Reply-To: <13011@nixpkgs.nixlore.dev>
References: <13011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13011#issuecomment-246143756
X-GitHub-Login: Warbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I agree this should be closed.

For the record, it _is_ possible to work around this, by using pure shells and setting `NIX_PATH` and `NIX_REMOTE` appropriately. Whether that's a good idea or not is another question ;)
