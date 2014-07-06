From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: Allow booting nixos from a subdirectory of the root device
Date: Sun, 06 Jul 2014 08:23:34 +0000
Message-ID: <3143.c48105903@nixpkgs.nixlore.dev>
In-Reply-To: <3143@nixpkgs.nixlore.dev>
References: <3143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3143#issuecomment-48105903
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible problem. Poweroff sometimes hangs. Could this be a problem about umounting the file systems in the correct order? Any hints where should I look to fix this?
