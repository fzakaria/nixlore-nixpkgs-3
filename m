From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EFI installation using rEFInd
Date: Sat, 06 Sep 2025 07:03:22 +0000
Message-ID: <28642.c3261441386@nixpkgs.nixlore.dev>
In-Reply-To: <28642@nixpkgs.nixlore.dev>
References: <28642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28642#issuecomment-3261441386
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would note that this support is still _initial_ (not experimental). You can see the demo tested in a VM. (https://github.com/NixOS/nixpkgs/pull/414394#issuecomment-3258990062)

https://github.com/GrandtheUK/refind-nix by @GrandtheUK has a more or less implementation of what we should be aiming for (using the official installer script). But this is fine as a starter, for now.

@GrandtheUK would you be willing to upstream your module?
