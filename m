From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable /etc/rc.local compatibility via systemd
Date: Mon, 19 Jan 2015 14:06:52 +0000
Message-ID: <5848.c70496548@nixpkgs.nixlore.dev>
In-Reply-To: <5848@nixpkgs.nixlore.dev>
References: <5848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5848#issuecomment-70496548
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bluescreen303 I agree that it has lots of drawbacks. Nobody is perfect.
The difference is that either you need to write **+20** non-obvious or just +2 very obvious for beginner lines.

I'm a beginner, I've tried to adopt your code into my `configuration.nix` file and no success. It will probably take me another 15 or more minutes to make it work, but IMHO another human won't be patient with this and won't be able to run his custom application. This is sad.

If noone finds this PR useful, then feel free to close it. I don't mind. :-)

PR code updated

> _Simplicity is the ultimate sophistication. -- Leonardo da Vinci_
