From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: init easywatch and staticjinja
Date: Fri, 21 Dec 2018 18:47:46 +0000
Message-ID: <52637.r187500232@nixpkgs.nixlore.dev>
In-Reply-To: <52637@nixpkgs.nixlore.dev>
References: <52637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52637#pullrequestreview-187500232
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A more preferred attribute in the commit msgs would be
`pythonPackages.blah: init at blah`
Because ofborg will build the packages.

If you look at the https://github.com/NixOS/nixpkgs/pull/52637/checks it built python.
