From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim: idiomatic nix filetype plugin
Date: Tue, 24 Apr 2018 21:36:17 +0000
Message-ID: <39260.c384088016@nixpkgs.nixlore.dev>
In-Reply-To: <39260@nixpkgs.nixlore.dev>
References: <39260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39260#issuecomment-384088016
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My fault. I manually edited the patch and didn't actually try it out. The
new range (line 87, see my new comment there) needs to change as well. I
can't do that now but I can do it later this evening. Feel free to beat me
to the punch...

Link to comment:
https://github.com/NixOS/nixpkgs/pull/39260/files#r183887309

On Tue, Apr 24, 2018, 17:00 Daiderd Jordan <notifications@github.com> wrote:

> This seems to have broken the basic filetype support. I have no idea why
> but ftplugin/nix.vim only contains this:
>
> " Only do this when not done yet for this bufferif exists("b:did_ftplugin")
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/39260#issuecomment-384078342>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAg3qjNQmhUklqPvMQOU6pQkSB8WFtbhks5tr5J3gaJpZM4TdmQZ>
> .
>
