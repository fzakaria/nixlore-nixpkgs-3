From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev service: generate hwdb database from all udev packages
Date: Mon, 01 Feb 2016 10:17:53 +0000
Message-ID: <12724.c177893976@nixpkgs.nixlore.dev>
In-Reply-To: <12724@nixpkgs.nixlore.dev>
References: <12724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12724#issuecomment-177893976
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is that a good thing? This makes the system closure bigger.

Also, there  is no `udev` package anymore, it's just an alias for systemd. And we were definitely using systemd's hwdb files.
