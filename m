From: "AlexSKaye" <AlexSKaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slim uses "Session: xterm" instead of "Session: none + xmonad"
Date: Sat, 18 Apr 2015 07:42:01 +0000
Message-ID: <4300.c94140753@nixpkgs.nixlore.dev>
In-Reply-To: <4300@nixpkgs.nixlore.dev>
References: <4300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4300#issuecomment-94140753
X-GitHub-Login: AlexSKaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just started using NixOS yesterday, and I can confirm this bug is still present. I have `services.xserver.desktopManager.default = "none";` in my configuration as well.
