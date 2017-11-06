From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: 6.8 -> 8.0
Date: Mon, 06 Nov 2017 06:57:22 +0000
Message-ID: <31298.c342062004@nixpkgs.nixlore.dev>
In-Reply-To: <31298@nixpkgs.nixlore.dev>
References: <31298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31298#issuecomment-342062004
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, in reality it does sometimes happen that people using macOS try to build packages declared Linux-only and then ask to change the platform set (or submit a PR with fixes, if some changes to the build are needed).

I think the Darwin part of Hydra is weaker than the Linux part, too; and without tests we won't even know if the builds are useful until someone with a Mac investigates.
