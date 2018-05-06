From: "tiramiseb" <tiramiseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL.so missing in the mesa-drivers package
Date: Sun, 06 May 2018 12:58:37 +0000
Message-ID: <40001.c386877679@nixpkgs.nixlore.dev>
In-Reply-To: <40001@nixpkgs.nixlore.dev>
References: <40001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40001#issuecomment-386877679
X-GitHub-Login: tiramiseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so it is indeed a change in mesa-drivers.
It may impact other packages too... I think I was having a similar problem with other packages, but I'm not sure anymore and I prefer taking care of one thing at a time. Once I have the pyopengl stuff working, I'll take a look at the other problems I had...

Now that I see how it is done for pyopengl, I may make a PR to do the same on another package, if needed. Thanks
