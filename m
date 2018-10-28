From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modifying a service in systemd.user.services does not cause daemon-reload
Date: Sun, 28 Oct 2018 00:23:12 +0000
Message-ID: <7326.c433666030@nixpkgs.nixlore.dev>
In-Reply-To: <7326@nixpkgs.nixlore.dev>
References: <7326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7326#issuecomment-433666030
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this is fixed.  `restartIfChanged` still needs fixing, but perhaps we can open a new issue for that? Lets close this one
