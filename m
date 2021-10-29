From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: better support non-anonymous services
Date: Fri, 29 Oct 2021 20:16:23 +0000
Message-ID: <48625.c955023021@nixpkgs.nixlore.dev>
In-Reply-To: <48625@nixpkgs.nixlore.dev>
References: <48625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48625#issuecomment-955023021
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the configuration doesn't enable Tor client features,
> generate a configuration file that explicitly includes this disabling
> to allow such non-anonymous hidden services to be created

both should be possible

i mean, i want to use tor to both

* provide non-anonymous hidden services with `HiddenServiceSingleHopMode = true`
* have an anonymous system-wide tor client with the usual 3 hops

seems like this requires running two separate tor daemons
