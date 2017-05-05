From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python tox completelxy broken due to not using an environment to build it
Date: Fri, 05 May 2017 13:55:42 +0000
Message-ID: <25026.c299471000@nixpkgs.nixlore.dev>
In-Reply-To: <25026@nixpkgs.nixlore.dev>
References: <25026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25026#issuecomment-299471000
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's already other issues where its stated that tox is broken so I'm closing this.

In any case, if you need tox so badly, then why not use `python3`, install pip with `python3 -m ensurepip --user`, and then install tox there and work as you would on any other distro?
