From: "chrislambda" <chrislambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos default channel: use http instead of https
Date: Tue, 08 Dec 2015 15:41:13 +0000
Message-ID: <2688.c162921504@nixpkgs.nixlore.dev>
In-Reply-To: <2688@nixpkgs.nixlore.dev>
References: <2688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2688#issuecomment-162921504
X-GitHub-Login: chrislambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here, running OS X Yosemite 10.10.5.  I just ran the command:

curl https://nixos.org/nix/install | sh

and got

/nix/store/<stuff>/nix-1.10/bin/nix-channel: unable to check ‘https://nixos.org/channels/nixpkgs-unstable’
