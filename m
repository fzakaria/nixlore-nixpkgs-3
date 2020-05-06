From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a nixos-stable channel
Date: Wed, 06 May 2020 20:21:42 +0000
Message-ID: <87124.c624869426@nixpkgs.nixlore.dev>
In-Reply-To: <87124@nixpkgs.nixlore.dev>
References: <87124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87124#issuecomment-624869426
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak I think the intention was moreso to allow scripting that wasn't so brittle as to only refer to a single release, but whatever the current release at the time is. Instead of referring to `nixos-20.03` and then needing to update it ~6 months down the line, one could just "set-and-forget" `nixos-stable`.
