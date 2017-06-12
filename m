From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lifelines: init at unstable-2019-05-07
Date: Mon, 12 Jun 2017 23:17:41 +0000
Message-ID: <26537.c307961664@nixpkgs.nixlore.dev>
In-Reply-To: <26537@nixpkgs.nixlore.dev>
References: <26537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26537#issuecomment-307961664
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the manual recommends adding `-unstable` to the package name, not the version.

My suggestion of simply disabling the error flag obviates the need for pointing to your own fork, if that's the only reason to not use upstream.
