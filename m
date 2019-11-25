From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keybase fails to start
Date: Mon, 25 Nov 2019 20:06:14 +0000
Message-ID: <72324.c558319496@nixpkgs.nixlore.dev>
In-Reply-To: <72324@nixpkgs.nixlore.dev>
References: <72324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72324#issuecomment-558319496
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the ease of managing groups and restricting systemd units to specific groups: How about adding a "keybase" group that implies "the keybase service, if enabled, will be started for this user"?
