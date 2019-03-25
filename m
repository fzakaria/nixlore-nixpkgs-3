From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack crashes on upload
Date: Mon, 25 Mar 2019 16:03:37 +0000
Message-ID: <58273.c476264337@nixpkgs.nixlore.dev>
In-Reply-To: <58273@nixpkgs.nixlore.dev>
References: <58273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58273#issuecomment-476264337
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works here? Just uploaded file in chat with myself xD.

Not sure why that would be happening... maybe it needs some gtk bits in
profile/env that I happen to have but you don't? :/

On Mon, 25 Mar 2019 08:31:48 -0700, memberbetty <notifications@github.com> wrote:
> ## Issue description
> Slack crashes when trying to open the window that one can use to upload a file.
>
> > /run/current-system/sw/bin/slack
> > (electron) 'app.makeSingleInstance(cb)' is deprecated. Use 'app.requestSingleInstanceLock() and app.on('second-instance', cb)' instead.
> > Creating Slack Application
> > Cannot upload crash dump: cannot exec /usr/bin/wget
> > Failed to get crash dump id.
> > Report Id:
> > Segmentation fault
> >
>
> ### Steps to reproduce
> Press the '+'-button and select 'Your computer' in a chat.
>
> ## Technical details
> This happens with the `master` version of Slack that was updated a few days ago.
>
> cc: @dtzWill (author), @srhb (person who merged)
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/58273Non-text part: text/html
