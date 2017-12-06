From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build minimal ISO without X11?
Date: Wed, 06 Dec 2017 20:31:37 +0000
Message-ID: <32383.c349765528@nixpkgs.nixlore.dev>
In-Reply-To: <32383@nixpkgs.nixlore.dev>
References: <32383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32383#issuecomment-349765528
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try setting `environment.noXlibs = true`.
At least pam (depends on xauth) and dbus depend on X11.
