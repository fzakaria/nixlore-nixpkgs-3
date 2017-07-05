From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwlwifi firmware fails to load with kernel 4.12
Date: Wed, 05 Jul 2017 17:06:02 +0000
Message-ID: <27129.c313165713@nixpkgs.nixlore.dev>
In-Reply-To: <27129@nixpkgs.nixlore.dev>
References: <27129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27129#issuecomment-313165713
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've [merged `iwlwifi-fw-2017-06-27`](https://github.com/fpletz/linux-firmware/commit/ba26718709d880e18a21bb9a1ddee0d1a28f0a15) which has a new version of the `iwlwifi-8000C-27` firmware that should hopefully fix the issues from #22365.
