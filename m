From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: make configurable, can whitelist applications
Date: Sun, 02 Dec 2018 04:07:11 +0000
Message-ID: <45306.c443479659@nixpkgs.nixlore.dev>
In-Reply-To: <45306@nixpkgs.nixlore.dev>
References: <45306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45306#issuecomment-443479659
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've dropped `extraWhitelistedAgents` because people should just upstream that config to geoclue IIRC.

I feel like the removal of `enableDemoAgent` should be in a different pr, coinciding with the redshift change once this is in.

@jtojnar Is this ok, or do you still have reservations about it?
