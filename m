From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway-beta: init at 1.0-beta1
Date: Tue, 23 Oct 2018 16:41:27 +0000
Message-ID: <48829.c432325596@nixpkgs.nixlore.dev>
In-Reply-To: <48829@nixpkgs.nixlore.dev>
References: <48829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48829#issuecomment-432325596
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git isn't really required. You can set 'sway-version' in meson flags. I'm
not sure how it would work just including git since it won't have the git
directory to determine the version tag/commit.

On Tue, Oct 23, 2018, 4:44 AM xeji <notifications@github.com> wrote:

> *@xeji* approved this pull request.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/48829#pullrequestreview-167370432>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAT9dAzkyYDlCrnYpWbzjNmYlG83Hfhuks5unwEngaJpZM4Xzu6D>
> .
>
