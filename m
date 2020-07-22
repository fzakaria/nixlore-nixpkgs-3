From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android studio freezes after fresh install
Date: Wed, 22 Jul 2020 14:01:36 +0000
Message-ID: <62389.c662471081@nixpkgs.nixlore.dev>
In-Reply-To: <62389@nixpkgs.nixlore.dev>
References: <62389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62389#issuecomment-662471081
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi lem0n4de. This has been an issue with a few tiling window managers and java programs for a long time. 

Are you perhaps using a tiling window manager?

If so the fix is to export _JAVA_AWT_WM_NONREPARENTING=1 to your environment.
