From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a module for Emacs daemon
Date: Wed, 22 Jun 2016 07:13:45 +0000
Message-ID: <16356.c227662029@nixpkgs.nixlore.dev>
In-Reply-To: <16356@nixpkgs.nixlore.dev>
References: <16356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16356#issuecomment-227662029
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Failed to connect to bus: No such file or directory

I think that can be fixed by setting `XDG_RUNTIME_DIR=/run/user/$(id -u)`, assuming that `/run/user/0` has been setup by logging in to the icewm session.
