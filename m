From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make journald restart unconditionally when it crashes
Date: Sat, 02 Nov 2019 11:09:29 +0000
Message-ID: <72510.c549033448@nixpkgs.nixlore.dev>
In-Reply-To: <72510@nixpkgs.nixlore.dev>
References: <72510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72510#issuecomment-549033448
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you check how other distros handle this?

I've checked on Ubuntu, which uses the same upstream-provided [`systemd-journald.service.in`](https://github.com/systemd/systemd/blob/df957acc6603a04e62dee7e911c65dc7dbcb6208/units/systemd-journald.service.in), so will suffer from the same symptoms.

> Maybe it'd make sense to fix this in upstream systemd...

I've asked upstream at ~#13922~ https://github.com/systemd/systemd/issues/13922.
