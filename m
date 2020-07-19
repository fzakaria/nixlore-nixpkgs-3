From: "goshatch" <goshatch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed fails to set time zone
Date: Sun, 19 Jul 2020 20:45:04 +0000
Message-ID: <68489.c660706264@nixpkgs.nixlore.dev>
In-Reply-To: <68489@nixpkgs.nixlore.dev>
References: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-660706264
X-GitHub-Login: goshatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue. I've been told on IRC that the only way to set the timezone is by using the `time.timeZone` option in `/etc/nixos/configuration.nix`. This does work, but it would be great to actually be able to set the timezone based on location.
