From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maestral: 0.2.6 -> 0.4.0
Date: Wed, 11 Sep 2019 06:37:20 +0000
Message-ID: <68478.c530243385@nixpkgs.nixlore.dev>
In-Reply-To: <68478@nixpkgs.nixlore.dev>
References: <68478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68478#issuecomment-530243385
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change to ```pythonPackages.keyring``` (apart from the update) is the addition of ```dbus-python``` that allows it to talk to kwallet.
