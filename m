From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr: 2.4.1 -> 2.5.2
Date: Wed, 12 Aug 2020 03:09:22 +0000
Message-ID: <88200.r465561509@nixpkgs.nixlore.dev>
In-Reply-To: <88200@nixpkgs.nixlore.dev>
References: <88200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88200#pullrequestreview-465561509
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing this on musl practically requires #95234 because otherwise `util-linux` (a dependency) does not build.

I'm currently building it on top of that.
