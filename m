From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-info: init
Date: Sat, 14 Oct 2017 12:19:11 +0000
Message-ID: <30397.c336631397@nixpkgs.nixlore.dev>
In-Reply-To: <30397@nixpkgs.nixlore.dev>
References: <30397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30397#issuecomment-336631397
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I was thinking u name would be sufficient for that, as it provides the
distro they’re on, and I’m not certain the utility of the specific distro
version. Except for NixOS, which we can tell from the channel. Does that
make sense? Would it make more sense to drop uname and use $VERSION instead?
On Sat, Oct 14, 2017 at 7:24 AM zimbatm <notifications@github.com> wrote:

> It might be useful to include source /etc/os-release && echo $VERSION to
> the report. Most linux systems are migrating to this new standard:
> https://www.freedesktop.org/software/systemd/man/os-release.html
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/30397#issuecomment-336628693>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAErrEz3s-s3ollJ18vnPysv9JugcLaVks5ssJoJgaJpZM4P5C35>
> .
>
