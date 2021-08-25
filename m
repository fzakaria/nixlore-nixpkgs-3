From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to systemd-networkd
Date: Wed, 25 Aug 2021 14:44:33 +0000
Message-ID: <10001.c905565386@nixpkgs.nixlore.dev>
In-Reply-To: <10001@nixpkgs.nixlore.dev>
References: <10001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10001#issuecomment-905565386
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `networking.*` options predate networkd. And the fact that these options exist is what allows us to switch to different networking implementations without invalidating every configuration.
