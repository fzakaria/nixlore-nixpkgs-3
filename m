From: "luke-clifton" <luke-clifton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catt: 0.10.3 -> 0.11.0
Date: Mon, 09 Mar 2020 05:39:19 +0000
Message-ID: <81707.c596340597@nixpkgs.nixlore.dev>
In-Reply-To: <81707@nixpkgs.nixlore.dev>
References: <81707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81707#issuecomment-596340597
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why? Most of the nix tools use the SRI hashes now.

On Mon., 9 Mar. 2020, 10:11 am Mario Rodas, <notifications@github.com>
wrote:

> *@marsam* commented on this pull request.
> ------------------------------
>
> In pkgs/applications/video/catt/default.nix
> <https://github.com/NixOS/nixpkgs/pull/81707#discussion_r389436280>:
>
> >
>
>    src = fetchPypi {
>
>      inherit pname version;
>
> -    sha256 = "08rjimcy9n7nvh4dz9693gjmkq6kaq5pq1nmjjsdrb7vb89yl53i";
>
> +    hash = "sha256:1vq1wg79b7855za6v6bsfgypm0v3b4wakap4rash45mhzbgjj0kq";
>
>
> ⬇️ Suggested change
>
> -    hash = "sha256:1vq1wg79b7855za6v6bsfgypm0v3b4wakap4rash45mhzbgjj0kq";
>
> +    sha256 = "1vq1wg79b7855za6v6bsfgypm0v3b4wakap4rash45mhzbgjj0kq";
>
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/81707?email_source=notifications&email_token=ABQIYCHQE5MJEO7BKQZWYTDRGRF4NA5CNFSM4LBBODPKYY3PNVWWK3TUL52HS4DFWFIHK3DMKJSXC5LFON2FEZLWNFSXPKTDN5WW2ZLOORPWSZGOCYNUOSA#pullrequestreview-370886472>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ABQIYCBHUW2K5KPQPVBWSMTRGRF4NANCNFSM4LBBODPA>
> .
>
