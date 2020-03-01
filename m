From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-mfa: init at v0.0.12
Date: Sun, 01 Mar 2020 17:16:43 +0000
Message-ID: <80686.c593120736@nixpkgs.nixlore.dev>
In-Reply-To: <80686@nixpkgs.nixlore.dev>
References: <80686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80686#issuecomment-593120736
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you need it locally for packaging another package, you can use an overlay https://nixos.wiki/wiki/Overlays

If you just need an environment where you can call it, you could idiomatic python method of using a venv to install and then use it within the venv. https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#how-to-consume-python-modules-using-pip-in-a-virtual-environment-like-i-am-used-to-on-other-operating-systems
