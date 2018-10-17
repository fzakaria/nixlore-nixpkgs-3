From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: init as package
Date: Wed, 17 Oct 2018 11:20:02 +0000
Message-ID: <48122.c430589557@nixpkgs.nixlore.dev>
In-Reply-To: <48122@nixpkgs.nixlore.dev>
References: <48122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48122#issuecomment-430589557
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra is it a question of data locality, so that the script can evolve at the same pace as NixOS?

Personally I don't tend to make a big distinction between both as they are in the same repo and have the same release schedule. NixOS is just another type of (albeit complex) derivation output.
