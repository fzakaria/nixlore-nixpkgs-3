From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: fix systemd-user daemon-reload in auto-upgrade service
Date: Wed, 03 Oct 2018 10:32:53 +0000
Message-ID: <47695.c426587946@nixpkgs.nixlore.dev>
In-Reply-To: <47695@nixpkgs.nixlore.dev>
References: <47695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47695#issuecomment-426587946
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji I guess you're on it and this message may be redundant (I'm writing it just in case it's not). But I think this should be backported to 18.09 since it throws warnings there as well.
