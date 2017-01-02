From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: provide /etc/hostname
Date: Mon, 02 Jan 2017 08:42:17 +0000
Message-ID: <21566.c269945291@nixpkgs.nixlore.dev>
In-Reply-To: <21566@nixpkgs.nixlore.dev>
References: <21566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21566#issuecomment-269945291
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jokogr: AFAICT, just change ```networking.hostName = builtins.readFile /etc/hostname;``` to ```networking.hostName = "thehostname";```.
