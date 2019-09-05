From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minecraft: Launcher is stuck at "Preparing..."
Date: Thu, 05 Sep 2019 03:06:57 +0000
Message-ID: <68123.c528177022@nixpkgs.nixlore.dev>
In-Reply-To: <68123@nixpkgs.nixlore.dev>
References: <68123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68123#issuecomment-528177022
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I can't launch either, and it doesn't seem to be a NixOS-specific problem, there's many more people having the same problem: https://www.minecraftforum.net/forums/support/java-edition-support/2985294-minecraft-launcher-stuck-on-preparing, also a bug report at https://bugs.mojang.com/browse/MCL-11990 (which was closed with Invalid??)

Anyways from the thread there it seems to indicate we finally need to update our launcher. The one we use in NixOS is like at least 4 years old, even though a new one has been release for a while.
