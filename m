From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update mpv and add support for vaapi
Date: Fri, 15 Aug 2014 14:28:36 +0000
Message-ID: <3602.c52311653@nixpkgs.nixlore.dev>
In-Reply-To: <3602@nixpkgs.nixlore.dev>
References: <3602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3602#issuecomment-52311653
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

again, note to myself, do not overthink and do not package packets if working 10h straight
my first commit and my first comment was right on spot,
problem was that I was testing in system environment and compiling to user environment, simple mistake if not careful
well the point is that video players NEED to be compiled with libva and only vaapi drivers are set runtime with nixos module option, therefore I will remove last commit asap
