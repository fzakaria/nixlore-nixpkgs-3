From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice: split help/translation files into separate derivation
Date: Wed, 04 Sep 2013 17:29:22 +0000
Message-ID: <899.c23808080@nixpkgs.nixlore.dev>
In-Reply-To: <899@nixpkgs.nixlore.dev>
References: <899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/899#issuecomment-23808080
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So separate to help output and symlink it back to core output. That would mean we build help only once per release.
