From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: beaker browser
Date: Sun, 08 Mar 2020 15:36:56 +0000
Message-ID: <38037.c596218446@nixpkgs.nixlore.dev>
In-Reply-To: <38037@nixpkgs.nixlore.dev>
References: <38037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38037#issuecomment-596218446
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should be less regarding and accept packages that use appimageTools.wrapType2, since this kind of application seems really annoying and discouraging to package, as show #66571 . You can be interesting on my work on #81833 , i now can provide a way to escape AppRun and let you run directly call ./beaker-browser .
