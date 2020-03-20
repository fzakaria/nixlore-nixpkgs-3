From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scribus fails to build on unstable
Date: Fri, 20 Mar 2020 21:46:35 +0000
Message-ID: <83003.c601923937@nixpkgs.nixlore.dev>
In-Reply-To: <83003@nixpkgs.nixlore.dev>
References: <83003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83003#issuecomment-601923937
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a regression due to a poppler bump. #77186
We already had a fix for `scribusUnstable` in #79585
cc @nh2 @Kiwi 
Upstream fix:
https://scribus.net/websvn/comp.php?repname=Scribus&compare%5B%5D=%2Ftrunk%2FScribus%2F%4023429&compare%5B%5D=%2Ftrunk%2FScribus%2F%4023428
