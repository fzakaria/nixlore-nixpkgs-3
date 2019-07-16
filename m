From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjackctl: 0.5.8 -> 0.5.9
Date: Tue, 16 Jul 2019 20:06:02 +0000
Message-ID: <64921.c511965331@nixpkgs.nixlore.dev>
In-Reply-To: <64921@nixpkgs.nixlore.dev>
References: <64921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64921#issuecomment-511965331
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it would be best to just merge this single update since the project make releases
in one batch
* https://sourceforge.net/p/qjackctl/mailman/message/36716826/

So we need the following on master also

*  Qsynth 0.5.7
*  Qsampler 0.5.6
*  QXGEdit 0.5.5
*  QmidiCtl 0.5.5
*  QmidiNet 0.5.5
