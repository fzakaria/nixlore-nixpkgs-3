From: "duckfullstop" <duckfullstop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Fri, 06 Sep 2019 16:12:05 +0000
Message-ID: <63720.c528917127@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-528917127
X-GitHub-Login: duckfullstop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we were pretty much set on having to use a separate image builder (potentially targeting a pi4 kernel package) due to some incompatible kernel changes (from what I remember?). Shipping a separate image in the interim is, at least in my opinion, not totally world ending.

(I wonder how other distributions with consoles are going to handle this?)
