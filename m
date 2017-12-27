From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No HTTPS after enabling ACME for nginx virtualHosts in 17.09
Date: Wed, 27 Dec 2017 23:33:56 +0000
Message-ID: <33116.c354195957@nixpkgs.nixlore.dev>
In-Reply-To: <33116@nixpkgs.nixlore.dev>
References: <33116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33116#issuecomment-354195957
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the output of `systemctl status nginx` and `journalctl -eu nginx`?
