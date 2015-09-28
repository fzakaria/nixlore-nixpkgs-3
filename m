From: "akaWolf" <akaWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: qtcreator: fix examples (make them visible)
Date: Mon, 28 Sep 2015 10:21:15 +0000
Message-ID: <9817.c143701755@nixpkgs.nixlore.dev>
In-Reply-To: <9817@nixpkgs.nixlore.dev>
References: <9817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9817#issuecomment-143701755
X-GitHub-Login: akaWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor 
Oh... Examples are contained in all submodules. So we need to install them for all submodules (probably in qt-submodule.nix), not only in qtbase.nix.
