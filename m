From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 20 Apr 2020 08:19:13 +0000
Message-ID: <82920.c616388825@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-616388825
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ArdaXi I'm hesitant on merging this before it's ready. There's a lot of flying components that are not yet fully fleshed out.

Once it's in nixpkgs, people might expect it to work and existing configurations not being broken. If people want to use this now, even before it's ready, they can just import the module code into their configuration.
