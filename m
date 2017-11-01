From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improvements for declarative nixos containers
Date: Wed, 01 Nov 2017 07:56:01 +0000
Message-ID: <3021.c341026268@nixpkgs.nixlore.dev>
In-Reply-To: <3021@nixpkgs.nixlore.dev>
References: <3021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3021#issuecomment-341026268
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@disassembler most stuff is implemented

>    Do not force a veth pair to be created when privateNetwork is
>    true (Sometimes you just want to isolate the container).

>    veth pairs are now created only when localAddress or hostAddress
>    are set.

>    Add a wantedBy option so that you can control when the container
>    unit should be started (defaults to multi-user.target).

still to be addressed
