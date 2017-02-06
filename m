From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: WARNING: File descriptor limit 1024 is too low for production servers. At least 8192 is recommended. Fix with "ulimit -n 8192".
Date: Mon, 06 Feb 2017 00:08:03 +0000
Message-ID: <22454.c277561571@nixpkgs.nixlore.dev>
In-Reply-To: <22454@nixpkgs.nixlore.dev>
References: <22454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22454#issuecomment-277561571
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc sure, but in this case i think it is not optional. We should package the software so it is usable in production.
