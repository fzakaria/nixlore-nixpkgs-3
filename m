From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Manual: Explicitly mark commands that require to be run as root
Date: Wed, 01 Jun 2016 18:12:35 +0000
Message-ID: <15589.c223078504@nixpkgs.nixlore.dev>
In-Reply-To: <15589@nixpkgs.nixlore.dev>
References: <15589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15589#issuecomment-223078504
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be that this breaks master?
i couldn't rebuild master until i reverted 5f8d14546...
but maybe my system is somehow screwed up

regards, iker

## error:

building path(s) ‘/nix/store/ayw4cj06j5s5n7hzmsnrlgxx5mm2lg09-nixos-manual’
manual.xml:7: element info: Relax-NG validity error : Did not expect element info there
manual.xml:15: element para: Relax-NG validity error : Did not expect element para there
manual.xml:19: element para: Relax-NG validity error : Element preface has extra content: para
manual.xml:7: element info: Relax-NG validity error : Element book has extra content: info
manual.xml fails to validate
builder for ‘/nix/store/9r15c60a2qhjpqsjgih0arw9hhyr26l0-nixos-manual.drv’ failed with exit code 3
