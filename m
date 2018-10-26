From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Enable Vault UI
Date: Fri, 26 Oct 2018 09:09:55 +0000
Message-ID: <49082.c433341767@nixpkgs.nixlore.dev>
In-Reply-To: <49082@nixpkgs.nixlore.dev>
References: <49082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49082#issuecomment-433341767
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disabled import from derivation by explicitly passing a lockfile I
thought.

On Fri, Oct 26, 2018, 02:24 Daiderd Jordan <notifications@github.com> wrote:

> I think the evaluation error is cause by the way yarn2nix works, it uses
> import from derivation which isn't allowed on ofborg or hydra.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/49082#issuecomment-433247751>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAmWo1FoG7q2Sqzn-ujhxx8KuJ3eu4FQks5uolYrgaJpZM4X5Sql>
> .
>
