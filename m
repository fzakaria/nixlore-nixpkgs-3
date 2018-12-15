From: "kenogo" <kenogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Sat, 15 Dec 2018 12:47:08 +0000
Message-ID: <47932.c447566095@nixpkgs.nixlore.dev>
In-Reply-To: <47932@nixpkgs.nixlore.dev>
References: <47932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47932#issuecomment-447566095
X-GitHub-Login: kenogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appeared that setting `hardware.opengl.driSupport32Bit = true; ` from [#45030 (comment)](https://github.com/NixOS/nixpkgs/pull/45030#issuecomment-429654106) did the trick (though I also switched to Prime and didn't try bumblebee with it yet)

That fixed it for me, too! This issue can be closed again, as far as I'm concerned. This info even already is in the wiki. I don't know why I missed that, sorry!
