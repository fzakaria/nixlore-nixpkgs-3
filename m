From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 24
Date: Sun, 05 Mar 2017 21:44:53 +0000
Message-ID: <23334.c284265453@nixpkgs.nixlore.dev>
In-Reply-To: <23334@nixpkgs.nixlore.dev>
References: <23334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23334#issuecomment-284265453
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @grahamc, it seems that the 2.10 derivation has some issues both on 17.03 and (cherry-picked onto) 16.09, at least for me: there are a bunch of Java class not found / link errors on startup and PulseAudio and systray support seem to be broken as a result (it still found my webcam fine).  I'm sorry to say this but I haven't actively been using Jitsi for a while and don't even have an XMPP account to test with now, so I should probably remove myself from its maintainers.
