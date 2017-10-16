From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] masterpdfeditor: init at 4.2.70
Date: Mon, 16 Oct 2017 12:11:11 +0000
Message-ID: <27790.c336867736@nixpkgs.nixlore.dev>
In-Reply-To: <27790@nixpkgs.nixlore.dev>
References: <27790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27790#issuecomment-336867736
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It did work inside a nix shell before. But I'm not sure about how Qt apps are meant to work.

----

EDIT: Qt apps are very side-effectful relying on some sort of plugin integration. So whether it works in nix-build, nix-env or nix-shell depends alot on the environment...
