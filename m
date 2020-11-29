From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-sandbox: A generic sandboxing module
Date: Sun, 29 Nov 2020 21:51:46 +0000
Message-ID: <87661.c735463822@nixpkgs.nixlore.dev>
In-Reply-To: <87661@nixpkgs.nixlore.dev>
References: <87661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87661#issuecomment-735463822
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil then we still end up with module authors using `1` without clearly knowing what it does, and `full`, which few module authors will use, as it might suddenly break.

The only difference would be "we can't change the meaning of `1` anymore".

I still don't see the harm in duplicating some of the sandboxing directives in each module. In fact I'd argue having them easily diff-able with what upstream provides is an advantage :-)
