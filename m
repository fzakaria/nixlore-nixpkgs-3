From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3status needs a default configuration file
Date: Mon, 16 Feb 2015 08:06:41 +0000
Message-ID: <5093.c74471792@nixpkgs.nixlore.dev>
In-Reply-To: <5093@nixpkgs.nixlore.dev>
References: <5093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5093#issuecomment-74471792
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looking at the i3status codebase, it may be enough to set $SYSCONFDIR while compiling, though I'm not confident enough to implement that. See search result here

https://github.com/mloskot/i3status/search?utf8=✓&q=/etc/i3status
