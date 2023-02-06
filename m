From: "xenoscopic" <xenoscopic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutagen doesn't install mutagen agents
Date: Mon, 06 Feb 2023 03:00:55 +0000
Message-ID: <81219.c1418432589@nixpkgs.nixlore.dev>
In-Reply-To: <81219@nixpkgs.nixlore.dev>
References: <81219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81219#issuecomment-1418432589
X-GitHub-Login: xenoscopic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @simensen, I believe this is fixed in Mutagen [v0.16.2](https://github.com/mutagen-io/mutagen/releases/tag/v0.16.2) (thanks to @dj95, who reported it in mutagen-io/mutagen#400 and fixed it in mutagen-io/mutagen#401).  It looks like the corresponding NixOS package needs to be updated — we're currently at Mutagen v0.16.4.  If you want to open a NixOS/nixpkgs PR for that, that's probably the way to go.  Feel free to @ mention me in that PR, otherwise I'll see if I can find some time to open it during this week.
