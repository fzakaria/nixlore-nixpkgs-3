From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: init at 2020-04-24
Date: Sat, 25 Apr 2020 16:43:30 +0000
Message-ID: <85930.c619407407@nixpkgs.nixlore.dev>
In-Reply-To: <85930@nixpkgs.nixlore.dev>
References: <85930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85930#issuecomment-619407407
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You want the version under `bin`, something like `/nix/store/nmrdpcsr4hp2inqm0691ndgw9b6cql9i-python-language-server-2020-04-17/bin/python-language-server`. I suspect your lack of `libstdc++.so.6` is some other problem...
