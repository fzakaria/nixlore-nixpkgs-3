From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pencil crashes on launch
Date: Thu, 17 May 2018 15:44:17 +0000
Message-ID: <40675.c389913088@nixpkgs.nixlore.dev>
In-Reply-To: <40675@nixpkgs.nixlore.dev>
References: <40675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40675#issuecomment-389913088
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So digging into this, I've realized that it's a Yarn/Electron app just like RocketChat (#39604). I'd really like us to get these kinds of apps working from source (right now pencil is just built from the .deb file). Otherwise we have to deal with random issues like this.
