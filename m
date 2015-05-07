From: "Jookia" <Jookia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ARM changes for the Jetson TK1 (and other multiplatform boards)
Date: Thu, 07 May 2015 10:03:04 +0000
Message-ID: <7740.c99801778@nixpkgs.nixlore.dev>
In-Reply-To: <7740@nixpkgs.nixlore.dev>
References: <7740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7740#issuecomment-99801778
X-GitHub-Login: Jookia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the notification!

This breaks my boot script generator which I'm working on. I've also made a patch on my local copy that changes kernelDTB from a boolean to a string allowing me to copy specific DTBs to be booted on. This is then used to generate a uEnv.txt file which specifies the initrd, kernel, root and DTB to boot. I plan to have this system working for the majority of the ARM platforms before I try and push it upstream.

If my work is in the same area as yours I'd be happy to talk and possibly join efforts.
