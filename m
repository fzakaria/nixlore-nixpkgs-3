From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to bind mount on certain hard drives
Date: Mon, 15 Jun 2020 02:39:27 +0000
Message-ID: <67465.c643871432@nixpkgs.nixlore.dev>
In-Reply-To: <67465@nixpkgs.nixlore.dev>
References: <67465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67465#issuecomment-643871432
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The parent directory of the installation target had insufficient permissions. `chmod o+rx` on that directory resolved the error.
> 
> Thanks to @euank for solving this.

Is there a change we can make to nixos-install that can make this work out of the box? I’m a little confused still that this only happens in certain cases.
