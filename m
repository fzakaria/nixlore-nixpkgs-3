From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard - waiting for DNS before trying to start the interface
Date: Sun, 13 Jan 2019 16:21:47 +0000
Message-ID: <30459.c453843220@nixpkgs.nixlore.dev>
In-Reply-To: <30459@nixpkgs.nixlore.dev>
References: <30459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30459#issuecomment-453843220
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The question is why this happens.

Yes, that would be good to know. @Mic92 do you have any ideas?

> Yours works also but what if you have multiple wg up?

Why would that make a difference? You'd  need to add a similar `preSetup` to each that uses DNS.
