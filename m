From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash completion errors when completing systemd units
Date: Thu, 06 Jul 2017 17:45:42 +0000
Message-ID: <7096.c313468967@nixpkgs.nixlore.dev>
In-Reply-To: <7096@nixpkgs.nixlore.dev>
References: <7096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7096#issuecomment-313468967
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch This is broken in another way now.

`journalctl -u zf<press tab>` results in an unresponsive shell for at least 1 minute (until Control-C is pressed) on an otherwise fast system (and never returning the completions).

17.03.git.81fceb2 (Gorilla)
