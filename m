From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus: Split options listenAddress and port
Date: Sun, 20 Sep 2020 20:21:12 +0000
Message-ID: <87700.c695831552@nixpkgs.nixlore.dev>
In-Reply-To: <87700@nixpkgs.nixlore.dev>
References: <87700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87700#issuecomment-695831552
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this breaks my existing working IPv6 setup due to a colon being in the address. Something like this really shouldn't occur on 2020. :cry:

Could someone please fix this?
