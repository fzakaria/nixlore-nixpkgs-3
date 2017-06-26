From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.terminal: 0.6.3 -> 0.8.5.1
Date: Mon, 26 Jun 2017 07:52:35 +0000
Message-ID: <26742.c310988085@nixpkgs.nixlore.dev>
In-Reply-To: <26742@nixpkgs.nixlore.dev>
References: <26742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26742#issuecomment-310988085
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth said

> I am not against the progress, but I think it might have sense to do the upgrade of all xfce components at once (release of 4.14 is a good timepoint for that) to avoid possible inter-component issues as they migrate to gtk3 one by one.

I agree, so I'll close this PR for now.

For future reference, I've asked on the xfce dev mailing list what the status of the various projects is. The answer is here:

https://mail.xfce.org/pipermail/xfce4-dev/2017-June/031966.html

The most important bits are:

> Xfce 4.12 is stable, Xfce 4.14 will be considered stable when it's released.
>
> If you look at https://mail.xfce.org/pipermail/xfce-announce/ archives, you'll see that lots of 4.12 components got bugfix/point releases since 4.12.0. Once 4.14 is released, bugfixes should concentrate on that 4.14 branch, there's not enough manpower to maintain two branches with totally different base components..
>
> As for stability, some distros started shipping parts of Xfce using already-migrated-to-gtk3 components, most of the developers are running Gtk3 versions of components (4.13.something, considered 'development releases'), bugs are being squashed out, and (to me) it's usable daily. YMMV.
