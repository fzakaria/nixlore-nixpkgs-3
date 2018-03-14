From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Wed, 14 Mar 2018 03:29:35 +0000
Message-ID: <36881.c372893187@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372893187
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko 

> I actually like X11

Well, okay, then. Let's agree to disagree on that point.

>  the actual problem here (I think) is that you want to replace libpulse implementation with one that talks with ALSA directly

`libcardiacarrest` doesn't talk to ALSA either, it only liberates you from the requirement to talk to PulseAudio. See the first sentence in the OP.

I do own a build farm and I did rebuild most of Nixpkgs with this change without issues already. Most of the discussion above is politics.
