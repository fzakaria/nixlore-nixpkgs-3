From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Wed, 27 Jan 2021 15:49:57 +0000
Message-ID: <63720.c768379560@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-768379560
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> Anybody knows what this is about? Using mainline from master with beta firmware in a Raspberry Pi 4 and trying to boot using USB.

I encountered this too. Only on the 8GiB pi, my 4GiB versions are fine. It loops through this resetting cpu boot loop, but oddly, as soon as I unplug a hdmi cable from it, and put it back in, it boots fine.
