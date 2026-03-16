From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patching packages that ship a configure script requires significant overrides
Date: Mon, 16 Mar 2026 19:12:23 +0000
Message-ID: <31236.c4069979756@nixpkgs.nixlore.dev>
In-Reply-To: <31236@nixpkgs.nixlore.dev>
References: <31236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31236#issuecomment-4069979756
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@nh2](https://github.com/nh2) have you tried adding the `autoreconfHook` instead?

Doesn't seem to work on GRUB for me. Let me check if it executes before or after postPatch
