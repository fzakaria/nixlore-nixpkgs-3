From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profiles/graphical.nix: Drop systemWide pulseaudio in iso
Date: Tue, 12 Nov 2019 06:48:55 +0000
Message-ID: <73232.c552759313@nixpkgs.nixlore.dev>
In-Reply-To: <73232@nixpkgs.nixlore.dev>
References: <73232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73232#issuecomment-552759313
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace 

> Did the users of `graphical.nix` ever use a root user?

Yes it did. That's why I added that line. I tested it myself both before and after adding the line on actual hardware.

> It appears `Demo user account` is what's used in `demo.nix`, so I'm not sure this was ever needed.

I'm not sure what `demo.nix` is for...
