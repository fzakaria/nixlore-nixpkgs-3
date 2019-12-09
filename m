From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option request: services.baloo.enable
Date: Mon, 09 Dec 2019 02:34:40 +0000
Message-ID: <63489.c563036955@nixpkgs.nixlore.dev>
In-Reply-To: <63489@nixpkgs.nixlore.dev>
References: <63489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63489#issuecomment-563036955
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was a local directory synced by syncthing if that matters.

On Sun, Dec 8, 2019, 20:31 Peter Hoeg <notifications@github.com> wrote:

> This probably doesn't help you very much, but I'd like to point out that
> baloo has gotten a lot better than it was in the past and the only cases
> where where it has run wild recently has been because it just did what it
> was supposed to - index files.
>
> You probably want to exclude network file systems and remote FUSE systems
> (I had a particularly bad experience with MP3FUSE) but as long as it just
> does local files, it absolutely flies.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/63489?email_source=notifications&email_token=AABXEN7X252VR56U7T3P44DQXWUYRA5CNFSM4HZE37G2YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEGHUBWY#issuecomment-563036379>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABXEN4I7F62P5F2IJW3QQLQXWUYRANCNFSM4HZE37GQ>
> .
>
