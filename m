From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VCV Rack build broken
Date: Thu, 17 Oct 2019 20:21:12 +0000
Message-ID: <71189.c543345581@nixpkgs.nixlore.dev>
In-Reply-To: <71189@nixpkgs.nixlore.dev>
References: <71189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71189#issuecomment-543345581
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer upstream has ignored packaging issues in the past so I'm not sure that is worth my time atm. There is Fork that focuses on improving packaging,but I'm not sure if we should switch at the moment.

Also the problematic line is fixed in already in master and only included on Mac's. With coming versions we can remove that patch.
