From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] gitlab: 11.10.4 -> 11.11.3
Date: Thu, 13 Jun 2019 07:19:06 +0000
Message-ID: <63056.c501581488@nixpkgs.nixlore.dev>
In-Reply-To: <63056@nixpkgs.nixlore.dev>
References: <63056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63056#issuecomment-501581488
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here, it fails in the grpc gem too, but for me while building boringssl, which seems to be vendored inside the grpc gem :laughing:

I looked into https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/gem-config/default.nix#L200, so we seem to be able to build a grpc gem successfully, but I'm not sure how to build it properly with bundix.

@alyssais @zimbatm @manveru, any pointers?
