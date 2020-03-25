From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-babel: 0.12.2 -> 1.0.0
Date: Wed, 25 Mar 2020 14:48:29 +0000
Message-ID: <83314.c603882433@nixpkgs.nixlore.dev>
In-Reply-To: <83314@nixpkgs.nixlore.dev>
References: <83314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83314#issuecomment-603882433
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds when I just rebuilt it locally. Not sure what caused the build
fail. I built it with ``nix-build -A sage -A sageWithDoc``, then ran
``nixpkgs-review pr 83314``, and got following:
```
https://github.com/NixOS/nixpkgs/pull/83314
4 package failed to build:
apache-airflow python37Packages.flask-appbuilder
python38Packages.apache-airflow python38Packages.flask-appbuilder

8 package built:
python27Packages.flask-babel python27Packages.ihatemoney
python37Packages.flask-babel python37Packages.ihatemoney
python38Packages.flask-babel python38Packages.ihatemoney sage sageWithDoc
```
Drew Risinger

On Wed, Mar 25, 2020 at 10:42 AM Timo Kaufmann <notifications@github.com>
wrote:

> Yes, I don't see it anymore either. Maybe it was fixed by some other
> change in master, or maybe I somehow got it confused with flask-appbuilder
> .
>
> I'm the maintainer of sage, if you upload the log as a github gist or
> something I might be able to help.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/83314#issuecomment-603878688>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ACNZYIYSHME2JVNTKIE2NQDRJIJ53ANCNFSM4LS7PNUQ>
> .
>
