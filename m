From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: set sysconfdir to /run/opengl-driver/etc
Date: Mon, 08 Jan 2018 01:40:55 +0000
Message-ID: <33590.c355870527@nixpkgs.nixlore.dev>
In-Reply-To: <33590@nixpkgs.nixlore.dev>
References: <33590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33590#issuecomment-355870527
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with `LIBGL_DEBUG=1 glxgears` to confirm the /etc/drirc warning goes away.
