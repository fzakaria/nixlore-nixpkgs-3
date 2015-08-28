From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_cli is totally broken with the default wpa_supplicant settings
Date: Fri, 28 Aug 2015 02:37:16 +0000
Message-ID: <9466.c135615793@nixpkgs.nixlore.dev>
In-Reply-To: <9466@nixpkgs.nixlore.dev>
References: <9466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9466#issuecomment-135615793
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this about an hour ago and accidentally came across this issue.

Just did a `pgrep -a wpa_supplication; systemctl stop wpa_supplicant` then manually ran it with `-O /var/run/wpa_supplicant` on the end. Is there a problem with exposing the interface directory like this by default?
