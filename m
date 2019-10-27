From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build simple Go program that makes use of C bindings
Date: Sun, 27 Oct 2019 13:39:18 +0000
Message-ID: <25959.c546695590@nixpkgs.nixlore.dev>
In-Reply-To: <25959@nixpkgs.nixlore.dev>
References: <25959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25959#issuecomment-546695590
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't no longer reproduce this on my system so I guess the issue is fixed?

`nixos-20.03pre198214.4cd2cb43fb3`

I created a PR to get rid of the workarounds: https://github.com/NixOS/nixpkgs/pull/72093
