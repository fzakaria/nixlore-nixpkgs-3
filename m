From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saleae-logic: new package
Date: Thu, 06 Jun 2013 14:01:46 +0000
Message-ID: <593.c19046904@nixpkgs.nixlore.dev>
In-Reply-To: <593@nixpkgs.nixlore.dev>
References: <593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593#issuecomment-19046904
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Static vars tend to be initialized = 0 by compilers. I'm not sure if this behavior is mandated by any C(++) standards though.
