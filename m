From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpacpi-bat: init at 3.0
Date: Tue, 08 Nov 2016 01:53:05 +0000
Message-ID: <20213.c259022157@nixpkgs.nixlore.dev>
In-Reply-To: <20213@nixpkgs.nixlore.dev>
References: <20213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20213#issuecomment-259022157
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orbekk is this the same `tpacpi-bat` which comes bundled with tlp ( `/nix/store/*-tlp-0.8/lib/tlp-pm/tpacpi-bat`  )? If it is package is cooler than the tlp bundled tpacpi-bat then it might be a good idea to replace it when building `tlp` :)
