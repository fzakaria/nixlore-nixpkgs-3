From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] [WIP] oslo-config: 4.13.2 -> 5.1.0
Date: Wed, 13 Dec 2017 13:37:19 +0000
Message-ID: <32602.c351393099@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602#issuecomment-351393099
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so many broken packages ... is it possible with `nox-review pr` to check for all packages which broke due to the pr?
a lot of issues due to `argparse`, not sure why this happens though. i would really fix the packages but moving them one-by-one to development/python-modules is quite some effort to go through
