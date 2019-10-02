From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lxd: 3.13 -> 3.18
Date: Wed, 02 Oct 2019 17:38:09 +0000
Message-ID: <70209.c537601599@nixpkgs.nixlore.dev>
In-Reply-To: <70209@nixpkgs.nixlore.dev>
References: <70209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70209#issuecomment-537601599
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, you could do me big favor for #69818:
Spin up nixos-vm build from my fork of the nixpkgs with lxd enabled, and run these:

+ initialize lxd: ``lxd init --auto`
+ launch a container: `lxc launch images:alpine/3.10`

And report the result of your effort in launching the container to the issue #69818:
