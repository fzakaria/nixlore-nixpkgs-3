From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ts3client is missing a library?
Date: Sun, 27 May 2018 13:40:04 +0000
Message-ID: <33274.c392331811@nixpkgs.nixlore.dev>
In-Reply-To: <33274@nixpkgs.nixlore.dev>
References: <33274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33274#issuecomment-392331811
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just opened a PR https://github.com/NixOS/nixpkgs/pull/41137 hopefully fixing this.
For future reference:
`LD_DEBUG=libs QT_DEBUG_PLUGINS=1 result/bin/ts3client` gives reasonably useful debugging information.
