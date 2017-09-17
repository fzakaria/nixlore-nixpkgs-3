From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs service: add support for TLS communication
Date: Sun, 17 Sep 2017 14:04:55 +0000
Message-ID: <27340.c330048253@nixpkgs.nixlore.dev>
In-Reply-To: <27340@nixpkgs.nixlore.dev>
References: <27340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27340#issuecomment-330048253
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a couple comments / requests, the most important one is to figure out whether or not the current approach puts the private key into the nix store, if yes we have to find a different way.
