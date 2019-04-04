From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Thu, 04 Apr 2019 15:37:32 +0000
Message-ID: <57027.c479949132@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-479949132
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If they were merged with a merge commit, I would try to merge them with git
merge, hopefully their parents are already in our target branch.

The other possibility is to merge master, this branch and all other PR to
staging. That should work and still preserve the PR pointers.

On Thu, 4 Apr 2019, 17:27 Tor Hedin Brønner, <notifications@github.com>
wrote:

> Np. So the prs that are already merged to staging should probably be
> cherry picked though?
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-479945196>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AArCY1zkEja4wBMokNfsBjjrZUeBK19pks5vdhnygaJpZM4bja01>
> .
>
