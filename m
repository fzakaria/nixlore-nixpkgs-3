From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsnap service: add 'verbose' config option
Date: Sun, 30 Apr 2017 20:23:11 +0000
Message-ID: <25353.c298254667@nixpkgs.nixlore.dev>
In-Reply-To: <25353@nixpkgs.nixlore.dev>
References: <25353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25353#issuecomment-298254667
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't recommend making this the default, since among other things it
logs the name of every file being logged, which can be a lot.

On Apr 30, 2017 22:20, "Joachim F." <notifications@github.com> wrote:

> LGTM. We might even consider enabling it unconditionally. It all goes to
> the log anyway, so we're not inconveniencing anybody by increasing the
> verbosity, right?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/25353#issuecomment-298254535>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAAM5rTLNseD4ga8rtqME8OBIXU9ADs3ks5r1O0igaJpZM4NMmjM>
> .
>
