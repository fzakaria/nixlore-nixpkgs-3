From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Refuse to install pkgs without specified license when allowUnfree = false
Date: Tue, 10 Jul 2018 22:53:31 +0000
Message-ID: <43231.c403991122@nixpkgs.nixlore.dev>
In-Reply-To: <43231@nixpkgs.nixlore.dev>
References: <43231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43231#issuecomment-403991122
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be essentially equivalent to making `licenses.unfree` the default value for `meta.license`.
