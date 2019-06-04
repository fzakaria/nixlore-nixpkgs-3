From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: add 'namespace' option to set interface netns
Date: Tue, 04 Jun 2019 06:17:50 +0000
Message-ID: <60983.c498536800@nixpkgs.nixlore.dev>
In-Reply-To: <60983@nixpkgs.nixlore.dev>
References: <60983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60983#issuecomment-498536800
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping! Unfortunately looks like some conflicts have developed, can you take a look when you get a chance?

This is a great feature to support IMO, for example I think it's one of the cleanest and most reliable ways to ensure all traffic (for whatever you run in this namespace) goes through wireguard.

Honestly I'm a little surprised similar isn't done for tor, to avoid leaks without having to use a VM.  Maybe that's not as practical or in fact is already common, but if so that's news to me! :).

Anyway, thanks and hopefully we can get this into a suitable state soon ^_^.
