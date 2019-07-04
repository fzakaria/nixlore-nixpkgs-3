From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs/shell.nix: don't use unnecessary GNU-specific option
Date: Thu, 04 Jul 2019 16:47:33 +0000
Message-ID: <64121.c508537483@nixpkgs.nixlore.dev>
In-Reply-To: <64121@nixpkgs.nixlore.dev>
References: <64121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64121#issuecomment-508537483
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

interesting...
```
$ [ "$(echo 1000; echo "")" == "1000" ] && echo yes
yes
$ [ "$(echo ""; echo 1000)" == "1000" ] && echo yes

$
```
Insane bash magic
