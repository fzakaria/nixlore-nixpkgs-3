From: "qrilka" <qrilka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Fri, 14 Dec 2018 23:24:05 +0000
Message-ID: <47932.c447508411@nixpkgs.nixlore.dev>
In-Reply-To: <47932@nixpkgs.nixlore.dev>
References: <47932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47932#issuecomment-447508411
X-GitHub-Login: qrilka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appeared that setting `hardware.opengl.driSupport32Bit = true; ` from https://github.com/NixOS/nixpkgs/pull/45030#issuecomment-429654106 did the trick (though I also switched to Prime and didn't try bumblebee with it yet)
