From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow-bin: 1.14.0 -> 2.1.0
Date: Tue, 03 Mar 2020 04:28:10 +0000
Message-ID: <81278.c593761688@nixpkgs.nixlore.dev>
In-Reply-To: <81278@nixpkgs.nixlore.dev>
References: <81278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81278#issuecomment-593761688
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir Sorry for breaking the other tensorflow with this.

Could we merge in #70910 (after possibly updating it to 2.1.0)?  That way we wouldn't have to carry around multiple versions of `tensorflow-estimator` (which I thought was strictly not allowed in the python package set).
