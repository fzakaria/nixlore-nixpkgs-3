From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enhance gnupg experience on OS X
Date: Tue, 08 Nov 2016 21:38:53 +0000
Message-ID: <16286.c259267804@nixpkgs.nixlore.dev>
In-Reply-To: <16286@nixpkgs.nixlore.dev>
References: <16286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16286#issuecomment-259267804
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hah that was me talking at Nixcon :) but no I haven't done anything more
with that. I'd much rather use xcbuild and not re-reverse engineer their
build internals. Did you use @matthewbauer's full wrapper or just xcbuild?
The CR is trying to make xcbuild work nicely with our pure tooling
On Tue, Nov 8, 2016 at 16:36 Dmitry Kalinkin notifications@github.com
wrote:

> I've just tried xcbuild and it seems to depend on xcode in runtime. I
> couldn't build pinentry-mac with just that. The PR seems to have much
> effort put into working around these things.
> 
> I also vaguely remember there was a talk at nixcon about xcode projects
> and how their syntax is similar to nix expressions. I wonder if that is
> still kicking.
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/16286#issuecomment-259267256, or mute
> the thread
> https://github.com/notifications/unsubscribe-auth/AAAKP819PxKuXvTXJqQ3lbBcFC_ctmM8ks5q8OtogaJpZM4I4NQN
> .
