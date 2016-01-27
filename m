From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uninitialized values $priority & $oldPriority
Date: Wed, 27 Jan 2016 10:30:15 +0000
Message-ID: <12635.c175538946@nixpkgs.nixlore.dev>
In-Reply-To: <12635@nixpkgs.nixlore.dev>
References: <12635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12635#issuecomment-175538946
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem on my machine: `nix-env -u` spews lots of warnings about uninitialized priority variables. A fix would be very much appreciated.
