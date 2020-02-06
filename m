From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to bind mount on certain hard drives
Date: Thu, 06 Feb 2020 14:46:03 +0000
Message-ID: <67465.c582938615@nixpkgs.nixlore.dev>
In-Reply-To: <67465@nixpkgs.nixlore.dev>
References: <67465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67465#issuecomment-582938615
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of things you could try:

- run `nixos-install` under `strace -f` and post the output. It will likely be quite big but should compress well. (One of the discourse posts has strace output but not with `-f` so we can’t see what children are doing.)
- Try installing NixOS unstable and see if that changes anything.
