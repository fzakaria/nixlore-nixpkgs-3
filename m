From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC 55 - Remove inactive Nixpkgs committers
Date: Fri, 26 Jul 2024 18:28:12 +0000
Message-ID: <88867.c2253267554@nixpkgs.nixlore.dev>
In-Reply-To: <88867@nixpkgs.nixlore.dev>
References: <88867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88867#issuecomment-2253267554
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are valid situations in which somebody get commit access without currently maintaining any packages.

Having the commit bit implies having a maintainership role - not necessarily a *package* maintainership role.

Indeed, sporadic package maintenance does not even require having a dedicated field in maintainers set. 

Therefore, if the person relinquished the maintainership, it makes no sense to keep the commit bit.
