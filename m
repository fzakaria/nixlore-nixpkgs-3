From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mediathekview: 9 -> 13.2.1
Date: Fri, 18 Jan 2019 03:16:21 +0000
Message-ID: <38964.c455413862@nixpkgs.nixlore.dev>
In-Reply-To: <38964@nixpkgs.nixlore.dev>
References: <38964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38964#issuecomment-455413862
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I've cleaned up a few things (derivation inputs, removed java flags) and removed the obsolete `zdfmediathk` package as well.

Edit: And moved the `flv.sh` helper script to the `share` folder.
