From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xterm 327 italic text crash
Date: Sun, 29 Jan 2017 16:22:18 +0000
Message-ID: <22271.c275924928@nixpkgs.nixlore.dev>
In-Reply-To: <22271@nixpkgs.nixlore.dev>
References: <22271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22271#issuecomment-275924928
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried to confirm this bug, and failed.

What I did is: Reboot. So essentially restarting the X server, I guess... and now it works as intended. So I guess the problem was more a problem of incompatibilities between an _old_ x server and a _new_ xterm rather than xterm itself.

Closed therefor.
