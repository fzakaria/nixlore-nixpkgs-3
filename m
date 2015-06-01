From: "KaiSforza" <KaiSforza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: Change python3 ver setting, add nogui version
Date: Mon, 01 Jun 2015 22:49:07 +0000
Message-ID: <7619.c107739836@nixpkgs.nixlore.dev>
In-Reply-To: <7619@nixpkgs.nixlore.dev>
References: <7619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7619#issuecomment-107739836
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #8125 for a better version of this, minus the nogui stuff. To actually get a package with no xorg stuff requires more than just editing the vim_configurable package, as python/python3 pull in xorg as well.
