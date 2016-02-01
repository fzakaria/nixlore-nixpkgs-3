From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev service: generate hwdb database from all udev packages
Date: Mon, 01 Feb 2016 17:15:36 +0000
Message-ID: <12724.c178075531@nixpkgs.nixlore.dev>
In-Reply-To: <12724@nixpkgs.nixlore.dev>
References: <12724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12724#issuecomment-178075531
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I've looked into `systemd` source, and it looks like they don't have any make flags anymore, simply having [a constant](https://github.com/NixOS/systemd/blob/nixos-v228/src/hwdb/hwdb.c#L44). I've changed the patch to only leave a comment "please remove this sometime later", so this is not a mass rebuild anymore.
