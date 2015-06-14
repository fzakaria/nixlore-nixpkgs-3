From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build of gnome2.gtkglextmm failed
Date: Sun, 14 Jun 2015 17:27:22 +0000
Message-ID: <8327.c111852887@nixpkgs.nixlore.dev>
In-Reply-To: <8327@nixpkgs.nixlore.dev>
References: <8327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8327#issuecomment-111852887
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you need gtkglextmm for? I discovered the same error a while back when I tried to package vpython (which depends on gtkglextmm).

My WIP branch is here: https://github.com/bjornfor/nixpkgs/tree/vpython2

Hm, it seems gtkglext 1.2.0 from 2006 is the newest version. Dead project?
