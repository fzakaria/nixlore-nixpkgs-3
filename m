From: "nschoe" <nschoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken cmake file with Qt5.10 full
Date: Wed, 21 Nov 2018 13:13:56 +0000
Message-ID: <40706.c440657817@nixpkgs.nixlore.dev>
In-Reply-To: <40706@nixpkgs.nixlore.dev>
References: <40706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40706#issuecomment-440657817
X-GitHub-Login: nschoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @viric you're a life saver. I've been struggling with this issue for months!

I have tried testing your patch, but the full qt rebuild that it triggered took 10 hours on my laptop and it ended up failing due to lack of space...

A good friend lended me his server which I'm using as a build farm (I'm hoping to be able to copy the clojure after or use it as a binary cache), it's been 4 hours, still building at the moment.
I'll report when the build completes.
