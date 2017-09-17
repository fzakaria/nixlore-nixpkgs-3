From: "Sophia-Gold" <Sophia-Gold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Sun, 17 Sep 2017 07:26:59 +0000
Message-ID: <29290.c330026641@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-330026641
X-GitHub-Login: Sophia-Gold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... I removed both those lines and still am experiencing the same behavior. After login with either gdm or SLiM I see a blank display manager screen with the cursor frozen :slightly_frowning_face: 

I was starting to wonder whether it has to do with a broken gnome extension as in #19269, but journalctl makes it seem like they're all loading fine. 

The dumps look about the same towards the end whether or not I disable xmonad and/or gnome; here's one with both enabled: https://gist.github.com/Sophia-Gold/95efcf6a10e83f36e0392e781e05c9b1
