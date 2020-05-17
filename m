From: "lloeki" <lloeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Sun, 17 May 2020 20:48:13 +0000
Message-ID: <82455.c629858467@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-629858467
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, but I did manage to get in and setup what I needed, as I can live with headless and 5.x.

I did go down to 4.19 ultimately though, but that was because `wlan0` wasn't showing up *at all* as an interface and wanted to check if it did on 4.19 (and it does show up there, but wifi performance is bad with dropped packets and wildly varying latencies, which is something I had on ArchLinux a long time ago but not on RetroPie 4.5.1 where it was perfect).
