From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add support for burp client/server services
Date: Tue, 13 Nov 2018 23:32:32 +0000
Message-ID: <48762.c438478984@nixpkgs.nixlore.dev>
In-Reply-To: <48762@nixpkgs.nixlore.dev>
References: <48762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48762#issuecomment-438478984
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If systemd gives up or throttles on its own after a few attempts, that's probably good enough.
I wasn't aware that systemd does that, if the service is set to restart automatically.

Looks good to me. I think it's ready for merge.
