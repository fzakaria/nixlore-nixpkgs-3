From: "amiloradovsky" <amiloradovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mawled: init at 20170517
Date: Sat, 20 May 2017 16:55:33 +0000
Message-ID: <25858.c302885275@nixpkgs.nixlore.dev>
In-Reply-To: <25858@nixpkgs.nixlore.dev>
References: <25858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25858#issuecomment-302885275
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 To be honest, I didn't actually tested it extensively, because it would require to disable my current DE (to execute `~/.xsession`). I only

- saw that error message(s) when tried to run it right from the DE -- that's no surprise
- observed that pressing Alt+P, or any other reserved keybinding, makes it fail -- as expected
- plus, people reported that it indeed works, on NixOS

But now, as I tried to actually use it as the WM (on another machine), i.e. via disabling a desktop manager and starting it from the terminal, I couldn't.

- On an amd64 laptop it doesn't fail, doesn't show the errors, or any reaction at all...
- In Qemu (i686), it crashed with segfailt

To recap, maybe I was too quick with opening the PR and it's still buggy as hell.
But I'd like to someone else confirm that it indeed behaves this way, and not just me forgetting to set some options. @jb55 ?
