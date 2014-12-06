From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Sat, 06 Dec 2014 19:41:15 +0000
Message-ID: <5246.c65910828@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-65910828
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currenlty they are not, i am not sure that's really a part of this layer. Different process managers have different ways for dependencies. In case of docker you would run multiple containers for each process, and sometimes you run service on many instances and do load balancing and other services depend on it.

I think it's up to systemd, supervisord, docker to define dependencies in their own way.
