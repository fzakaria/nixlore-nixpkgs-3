From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build libgda on darwin due to itstool error
Date: Tue, 19 Nov 2019 19:00:17 +0000
Message-ID: <73762.c555657040@nixpkgs.nixlore.dev>
In-Reply-To: <73762@nixpkgs.nixlore.dev>
References: <73762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73762#issuecomment-555657040
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it seems `libxml2Python` uses python2. Seems it was reverted to python2 because of breakage
* https://github.com/NixOS/nixpkgs/commit/860b22f5765a49949bb1526921f1661d7e4cd7a2

Should we add libxml2Python3 @FRidh?
