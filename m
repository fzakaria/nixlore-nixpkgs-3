From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Discord's move from Electron to Rust (Discord Phoenix)
Date: Sun, 20 Dec 2026 08:58:19 +0000
Message-ID: <583381.c7883815994@nixpkgs.nixlore.dev>
In-Reply-To: <583381@nixpkgs.nixlore.dev>
References: <583381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583381#issuecomment-7883815994
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It allows people to specify what they want. Nixpkgs' handling of Python is a good example: `python3` currently points to the same package as `python314`. If you just want the latest generally supported version of Python, you specify `python3` in your dependencies / environment list / whatever. If you specifically need Python v3.14, you specify `python314` and you can be confident it won't bump to v3.15.

We should distinguish between version identity and product identity. Specifically for Python, new versions come out every year, so it is just easier to have an alias. Discord rewrites come out every 11 years

Also Discord says that Phoenix is going to replace the main app. They are probably going to remove "Phoenix" branding and just name it "Discord". So I don't see much sense in having `discord-phoenix` in the future where "Phoenix" is not even a thing anymore. Especially if `discord-electron` stops working

Anyway, I'm fine with whatever @4evy decides
