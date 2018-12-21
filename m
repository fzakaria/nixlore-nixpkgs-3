From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mercurial: install zsh completions
Date: Fri, 21 Dec 2018 22:07:18 +0000
Message-ID: <51712.c449510300@nixpkgs.nixlore.dev>
In-Reply-To: <51712@nixpkgs.nixlore.dev>
References: <51712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51712#issuecomment-449510300
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for delay, updated as suggested!

Tested bash completion before/after, confirmed didn't work and now does
^_^.

On Mon, 10 Dec 2018 13:50:28 -0800, Renaud <notifications@github.com> wrote:
> c0bw3b commented on this pull request.
>
>
>
> > @@ -50,7 +50,8 @@ in python2Packages.buildPythonApplication {
>        chmod u+x $out/share/cgi-bin/hgweb.cgi
>
>        # install bash completion
>
> And refresh that comment to `install shell completions` or `install bash/zsh completions`
>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/51712#pullrequestreview-183415650Non-text part: text/html
