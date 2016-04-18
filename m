From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] brgenml1cupswrapper: init at 3.1.0-1 + fix regression and improvements
Date: Mon, 18 Apr 2016 20:24:37 +0000
Message-ID: <14765.c211562036@nixpkgs.nixlore.dev>
In-Reply-To: <14765@nixpkgs.nixlore.dev>
References: <14765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14765#issuecomment-211562036
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably due to Nix being non-strict, errors in the meta attribute won't reveal themselves before it is actually evaluated (which I guess it won't be if you're just building the package).
