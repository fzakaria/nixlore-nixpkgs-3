From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [doc] improve "getting the sources" chapter
Date: Mon, 03 Apr 2017 12:34:45 +0000
Message-ID: <24533.c291129678@nixpkgs.nixlore.dev>
In-Reply-To: <24533@nixpkgs.nixlore.dev>
References: <24533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24533#issuecomment-291129678
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra
> There is no nixos channel. See here for the list of channels: https://nixos.org/channels/

This is what I mean by "nixos channel": the channel that is named "nixos" on your system. This exists by default.

    # nix-channel --list
    nixos https://nixos.org/channels/nixos-17.03

Maybe my reformulation is confusing, but at least it seems to me that it is more accurate than what the manual currently says (since not everyone is following the unstable channel).
