From: "HappyEnt" <HappyEnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: reinit at 410.57
Date: Wed, 05 Sep 2018 21:58:49 +0000
Message-ID: <45030.c418895229@nixpkgs.nixlore.dev>
In-Reply-To: <45030@nixpkgs.nixlore.dev>
References: <45030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45030#issuecomment-418895229
X-GitHub-Login: HappyEnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think ```i686bundled``` is needed so the 64 bit package, instead of 32 bit, is used when building the i686-packages (Since we get the 32 bit libraries from there). Doesn't seem like there is anything stopping somebody on i686 from installing beta drivers which should not be possible.
