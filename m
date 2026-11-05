From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Discord's move from Electron to Rust (Discord Phoenix)
Date: Thu, 05 Nov 2026 08:38:55 +0000
Message-ID: <583381.c6653552458@nixpkgs.nixlore.dev>
In-Reply-To: <583381@nixpkgs.nixlore.dev>
References: <583381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583381#issuecomment-6653552458
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261105083855.QOpWGXpNreQVxVtxJS4XRl-KBfvFnmD4M7HgWnBLaQ8@z>

> 2\. What is this actually tracking? This seems like just an announcement. Packages are released all the time, we don't really need a dedicated issue for a new package. Maintainers will fix or drop their packages when this future client is released.

I used "tracking" because I couldn't find a better fit (I'm open to suggestions for a better label and/or title)

This issue is just meant as an early heads up for maintainers of existing Discord packages and mods. Moving away from Electron removes the entry points our current mod integrations rely on, so it's much more than a normal update

The intent here is to put the change on everyone's radar ahead of time
