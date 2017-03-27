From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange issue with multiple outputs on gfortran (and maybe others?) in Darwin
Date: Mon, 27 Mar 2017 12:44:41 +0000
Message-ID: <24197.c289442227@nixpkgs.nixlore.dev>
In-Reply-To: <24197@nixpkgs.nixlore.dev>
References: <24197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24197#issuecomment-289442227
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For better or worse a lot of packages depend on it on Darwin, and especially on gfortran

> On Mar 27, 2017, at 05:45, Vladimír Čunát <notifications@github.com> wrote:
>
> gcc isn't important on Darwin, is it? If you keep the behavior on ELF platforms, I think it's relatively safe.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or mute the thread.
>
