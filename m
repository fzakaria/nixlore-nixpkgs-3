From: "JeffLabonte" <JeffLabonte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anydesk 5.2.2 fails to start
Date: Wed, 26 Feb 2020 03:48:21 +0000
Message-ID: <81074.c591224570@nixpkgs.nixlore.dev>
In-Reply-To: <81074@nixpkgs.nixlore.dev>
References: <81074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81074#issuecomment-591224570
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the configuration and rebooted my computer just to make sure. Still doesn't work. This is strange.

https://pastebin.com/guFMQsJM -- result of ls /run/opengl-driver-32

[anydesk_strace.log](https://github.com/NixOS/nixpkgs/files/4253343/anydesk_strace.log)

it feels like I have missing or dangling references somehow. 🤔
