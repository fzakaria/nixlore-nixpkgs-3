From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 1.14.6 -> 1.16.1
Date: Fri, 20 Apr 2018 18:44:33 +0000
Message-ID: <30881.c383187476@nixpkgs.nixlore.dev>
In-Reply-To: <30881@nixpkgs.nixlore.dev>
References: <30881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30881#issuecomment-383187476
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I usually load ruby_2_5.devEnv via nix-shell. That would put the correct things on the path?

El 20 de abril de 2018 16:57:19 GMT+01:00, Michael Fellinger <notifications@github.com> escribió:
>Generally, please use the `bundlerEnv{}.wrappedRuby` and also
>`bundlerEnv{}.bundler` instead of the global nixpkgs ones. That should
>alleviate 99% of the problems.
>
>--
>You are receiving this because you commented.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/30881#issuecomment-383141519

--
Enviado desde mi dispositivo Android con K-9 Mail. Por favor, disculpa mi brevedad.
