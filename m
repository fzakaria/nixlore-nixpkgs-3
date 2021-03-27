From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: `steamlink`
Date: Sat, 27 Mar 2021 23:29:40 +0000
Message-ID: <77026.c808817094@nixpkgs.nixlore.dev>
In-Reply-To: <77026@nixpkgs.nixlore.dev>
References: <77026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77026#issuecomment-808817094
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not 100% related, but with the recent release of Steam Link for ``x86_64-linux`` https://steamcommunity.com/app/353380/discussions/10/3106892760562833187/, I just managed to get a clean build of Steam Link for x86-64. It uses pre-compiled libraries for SDL2 & ffmpeg because Valve patched the versions that they use for Steam Link. It's going to be added to my NUR soon (https://github.com/drewrisinger/nur-packages/pull/78), I could add it to ``nixpkgs`` if there's interest.

Either way, testing would be appreciated b/c I don't have a Linux x86 NixOS machine on the same network as a steam machine.

I haven't looked at the raspberry pi version recently, but some of the Valve patches seem to relate to armv7 (Raspberry Pi 32-bit), so having these Qt patches available might help efforts to package steamlink for ARM/Raspberry Pi as well.
