From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Quartus requires i686-linux to build on x86_64-linux
Date: Sat, 02 May 2020 01:52:44 +0000
Message-ID: <86506.c622651845@nixpkgs.nixlore.dev>
In-Reply-To: <86506@nixpkgs.nixlore.dev>
References: <86506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86506#issuecomment-622651845
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `i686-linux` to `extra-platforms` yields a working x86_64 Quartus. Very strange...
