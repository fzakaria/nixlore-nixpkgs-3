From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: set sysconfdir to /run/opengl-driver/etc
Date: Mon, 08 Jan 2018 01:39:06 +0000
Message-ID: <33590.c355870443@nixpkgs.nixlore.dev>
In-Reply-To: <33590@nixpkgs.nixlore.dev>
References: <33590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33590#issuecomment-355870443
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat since you made the comment about drirc.

I used `${driverLink}/etc` in case you could override drirc with `hardware.opengl.extraPackages`, but i'm not totally sure if that's possible. `${driver}/etc` would also work for the default drirc.

PR to staging because mesa.
