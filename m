From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Configurable FFmpeg expression, fdk-aac library, license fixes
Date: Tue, 07 Jan 2014 15:52:03 +0000
Message-ID: <1461.c31749040@nixpkgs.nixlore.dev>
In-Reply-To: <1461@nixpkgs.nixlore.dev>
References: <1461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1461#issuecomment-31749040
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at this and upgraded some.
Especially for packages that depend on the older versions of ffmpeg
(0.6._, 0.10._) this was without luck. I tried intermediate releases
(0.8, 0.11, 1.0, 1.1) too. There might be unofficial patches for some
packages and in many cases they might be simple to fix manually, but I
didn't look further than official releases.
