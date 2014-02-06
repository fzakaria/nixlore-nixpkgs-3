From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: systemd user services
Date: Thu, 06 Feb 2014 14:03:29 +0000
Message-ID: <1689.c34325170@nixpkgs.nixlore.dev>
In-Reply-To: <1689@nixpkgs.nixlore.dev>
References: <1689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1689#issuecomment-34325170
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some ideas for how to do this properly (and they would even work on non-nixos systems that use systemd), but they will need to wait until #1021 is fixed as systemd has changed how user services work since our systemd version.
