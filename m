From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lsb_release useless on NixOS
Date: Tue, 21 Feb 2017 19:51:42 +0000
Message-ID: <22729.c281459979@nixpkgs.nixlore.dev>
In-Reply-To: <22729@nixpkgs.nixlore.dev>
References: <22729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22729#issuecomment-281459979
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wow, just a tad out of date :)
On Tue, Feb 21, 2017 at 14:50 Michael Weiss <notifications@github.com>
wrote:

> I installed the lsb-release package on NixOS 16.09 and created
> /etc/lsb-release, but still get:
>
> Seems like the version in nixpkgs (currently 1.4 from 2001-01-04 :D) is
> outdated and still from sourceforge
> <https://sourceforge.net/projects/lsb/>.
>
> I think the most recent version is 4.1 (repo-link
> <http://bzr.linuxfoundation.org/loggerhead/lsb/>) or 5.0 (news-link
> <https://wiki.linuxfoundation.org/lsb/start>).
>
> We should probably upgrade the tool first and then test it again.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/22729#issuecomment-281459722>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAAKP7d78Fs-3rnjz9yfMmR6Jj5gkve1ks5re0AYgaJpZM4L-uHL>
> .
>
