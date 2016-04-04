From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timesyncd.service clutters /tmp and /var/tmp with junk
Date: Mon, 04 Apr 2016 10:05:47 +0000
Message-ID: <10054.c205226214@nixpkgs.nixlore.dev>
In-Reply-To: <10054@nixpkgs.nixlore.dev>
References: <10054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10054#issuecomment-205226214
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm, well, each of these directories may have not been junk at the time it was created and used, but now they are. Clearly, timesyncd doesn't need 5 separate private `/tmp`s, no?
