From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: testdisk/photorec packaged twice
Date: Mon, 02 Sep 2019 20:10:54 +0000
Message-ID: <67953.c527235821@nixpkgs.nixlore.dev>
In-Reply-To: <67953@nixpkgs.nixlore.dev>
References: <67953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67953#issuecomment-527235821
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad I think. My search for "photorec" returned nothing so I assumed the whole testdisk-photorec package was missing and added it.

What about pointing both attrs to the first one and updating its description to include the photorec part? We should also actually update it to 7.1 while we are at it (it's stable now)
