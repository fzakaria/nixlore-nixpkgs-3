From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login fails with lightdm
Date: Wed, 27 May 2015 17:47:22 +0000
Message-ID: <7902.c106010587@nixpkgs.nixlore.dev>
In-Reply-To: <7902@nixpkgs.nixlore.dev>
References: <7902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7902#issuecomment-106010587
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll probably just disable it. It seems like it is causing more pain than
it is worth.

On Wed, May 27, 2015, 03:56 Vladimír Čunát notifications@github.com wrote:

> @wkennington https://github.com/wkennington: I wonder if the capability
> support in libgcrypt is a good default setting. So far I only know about it
> causing trouble. I checked some distros, and none have libgcrypt depending
> on libcap (Debian, Fedora, Arch, Ubuntu). It might be just that such config
> receives too little testing.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/7902#issuecomment-105867740.
