From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: Allow booting nixos from a subdirectory of the root device
Date: Tue, 01 Jul 2014 15:18:04 +0000
Message-ID: <3143.c47669280@nixpkgs.nixlore.dev>
In-Reply-To: <3143@nixpkgs.nixlore.dev>
References: <3143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3143#issuecomment-47669280
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactored under config.lib.fileSystems. `rootDirectory` guesses the sub directory of a device under which nixos has been installed. `orderedForBoot` is the list of file systems ordered by dependency to be mounted in the initrd.
