From: "vikstrous" <vikstrous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add config.services.xserver.windowManager.sway
Date: Thu, 26 Jan 2017 09:33:14 +0000
Message-ID: <19663.c275344318@nixpkgs.nixlore.dev>
In-Reply-To: <19663@nixpkgs.nixlore.dev>
References: <19663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19663#issuecomment-275344318
X-GitHub-Login: vikstrous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this out. I was using slim. Sway started and it even loaded my i3 config and ran i3status without me creating a separate sway config. However, whenever I tried to create a terminal, the process started but it was not visible on the screen. Looking at the process tree in htop I could see all of my terminals and they were all under pid 1. Everything looked normal, I just couldn't see them.
