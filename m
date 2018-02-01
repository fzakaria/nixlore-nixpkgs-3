From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: set default wordlist for look
Date: Thu, 01 Feb 2018 09:41:48 +0000
Message-ID: <34486.c362211834@nixpkgs.nixlore.dev>
In-Reply-To: <34486@nixpkgs.nixlore.dev>
References: <34486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34486#issuecomment-362211834
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if it is necessary to add `scowl` to `propagatedBuildInputs` as this already seems to work fine on my local machine, but I have a feeling this might cause problems when the package is built on a remote host.
