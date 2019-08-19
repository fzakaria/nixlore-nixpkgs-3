From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timesyncd fails at step STATE_DIRECTORY on semi-clean install
Date: Mon, 19 Aug 2019 22:37:05 +0000
Message-ID: <64922.c522780395@nixpkgs.nixlore.dev>
In-Reply-To: <64922@nixpkgs.nixlore.dev>
References: <64922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64922#issuecomment-522780395
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... we have no way to distinguish between "stateVersion = "19.09";" and "unset stateVersion".

There, kinda, is. See `highestPrio` use in 1f0b6922d3c2de3da235a7075d0d3cb9255b7cd7.
