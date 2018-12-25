From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pywb: init at 2.1.0; init pythonPackages.{warcio, surt, portalocker, certauth, wsgiprox, py3amf, redis_2, lupa, fakeredis}
Date: Tue, 25 Dec 2018 13:17:06 +0000
Message-ID: <52814.c449849745@nixpkgs.nixlore.dev>
In-Reply-To: <52814@nixpkgs.nixlore.dev>
References: <52814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52814#issuecomment-449849745
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to use `__darwinAllowLocalNetworking = true;` on `wsgiprox` and `pywb` instead of disabling the tests on Darwin. 

(via [some interesting macOS sandbox code](https://github.com/NixOS/nix/blob/ff342fc0c2be662dd9791ff32b4d6d63e35aa2e9/src/libstore/sandbox-defaults.sb#L40-L61))
