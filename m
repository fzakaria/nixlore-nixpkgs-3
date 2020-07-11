From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Sat, 11 Jul 2020 14:58:49 +0000
Message-ID: <73795.c657076484@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-657076484
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We only use configs from 2.10 so that it should be safe.

We cannot use non-versioned config location since it might break apps from the future and from the past.

I suggest we drop non-versioned config on NixOS, altogether when we decide to stop supporting apps running fontconfig <2.11.
