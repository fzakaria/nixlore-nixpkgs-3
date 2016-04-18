From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch default KDE to 5.5 Plasma.
Date: Mon, 18 Apr 2016 10:07:40 +0000
Message-ID: <14369.c211308970@nixpkgs.nixlore.dev>
In-Reply-To: <14369@nixpkgs.nixlore.dev>
References: <14369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14369#issuecomment-211308970
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens I don't really know how to look into the causes, the events happen when I don't use the computer, when it have been in sleep for some time. Sometimes I get a stacktrace, I can post one tomorrow.

I have glamor and powerManagement enabled, and kde5.kwallet in system packages. But I use same config at my laptop. I don't know what log may be relevant or if I can start a program that helps debugging this?

But I can try https://github.com/NixOS/nixpkgs/pull/14517 when this is released to the channel, I think it's better to debug this if the issue still exists at 5.6.
