From: "ag91" <ag91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nix Mac OS X Sierra 10.12.4] mu-0.9.18 cannot install due to pmccabe-2.6 error
Date: Wed, 05 Apr 2017 07:14:39 +0000
Message-ID: <24636.c291774858@nixpkgs.nixlore.dev>
In-Reply-To: <24636@nixpkgs.nixlore.dev>
References: <24636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24636#issuecomment-291774858
X-GitHub-Login: ag91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this works!

On Tue 04 Apr 2017 at 20:59, Daiderd Jordan <notifications@github.com> wrote:

> It seems the pmccabe dependency is not used or at least optional, this builds fine without it.
>
> mu.override { pmccabe = null; }
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or mute the thread.
