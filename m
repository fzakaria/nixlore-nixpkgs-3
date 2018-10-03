From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: fix systemd-user daemon-reload in auto-upgrade service
Date: Wed, 03 Oct 2018 05:34:36 +0000
Message-ID: <47695.c426516963@nixpkgs.nixlore.dev>
In-Reply-To: <47695@nixpkgs.nixlore.dev>
References: <47695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47695#issuecomment-426516963
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 It's fine, I'm running on a not-yet stable branch and can expect things like this and trying to be a good tester by reporting such things.

I haven't had time to test it yet, may take a couple of days for me to find that time. But the change looks simple, clean and totally reasonable.

As long as the full path to `su` is in there it should be fine and this nice addition to the switching will probably stop haunting you now ;)
