From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager-wait-online.service is broken
Date: Mon, 15 Apr 2019 19:43:06 +0000
Message-ID: <59603.c483390702@nixpkgs.nixlore.dev>
In-Reply-To: <59603@nixpkgs.nixlore.dev>
References: <59603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59603#issuecomment-483390702
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, #51382 wasn't really tested sufficiently enough to backport it to 19.03.

We could fix `NetworkManager-wait-online.service` by changing the unit name it looks for in `nm-online` for 19.03, though (without changing anything in master)
