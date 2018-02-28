From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.0.0-rc3 -> 7.0.1
Date: Wed, 28 Feb 2018 06:33:36 +0000
Message-ID: <36065.c369136386@nixpkgs.nixlore.dev>
In-Reply-To: <36065@nixpkgs.nixlore.dev>
References: <36065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36065#issuecomment-369136386
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not apply this update for now. 
As I said in #35444, this version builds and starts, but crashes on the first 2 or 3 minutes due to [this bug](https://github.com/Tribler/tribler/issues/3440).
It would be better to wait until there is a fix.
