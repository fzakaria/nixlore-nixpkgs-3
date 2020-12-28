From: "mlen" <mlen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Mon, 28 Dec 2020 21:57:36 +0000
Message-ID: <34084.c751876735@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-751876735
X-GitHub-Login: mlen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the gist https://gist.github.com/mlen/b82b8f53d4084686d0f004664a095edb.

I'm using a custom package overlay, where I pull the `default.nix` file in. After everything is configured you still need to run `chrome-remote-desktop --start`. I think I used the headless setup to get it running.
