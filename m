From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: don't refer to deprecated option aliases
Date: Sat, 19 Oct 2019 09:20:12 +0000
Message-ID: <71338.c544119062@nixpkgs.nixlore.dev>
In-Reply-To: <71338@nixpkgs.nixlore.dev>
References: <71338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71338#issuecomment-544119062
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The options have been equivalent, with the `gc-` versions deprecated, since Nix 2.0. I'm not sure for how long we should be counting on Nix*OS* systems running Nix 1.x.
