From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General infrastructure for packaging Python packages that use PyO3 / maturin to build native Rust extensions
Date: Mon, 26 Oct 2020 12:59:12 +0000
Message-ID: <83614.c716529218@nixpkgs.nixlore.dev>
In-Reply-To: <83614@nixpkgs.nixlore.dev>
References: <83614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83614#issuecomment-716529218
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gah, orjson requires rust nightly! I don't think we can package anything using nightly? And the common workarounds I found don't work... ugh.. I guess it's about time I gave up on an up to date version of anki as well -_-

Sorry for the noise, keep going, nothing to see here!
