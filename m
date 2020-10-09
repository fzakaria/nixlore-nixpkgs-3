From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Fri, 09 Oct 2020 11:48:09 +0000
Message-ID: <79877.c706134900@nixpkgs.nixlore.dev>
In-Reply-To: <79877@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-706134900
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just move it to a let binding inside the place it’s used instead of
exposing it from lib?

On Fri, Oct 9, 2020 at 12:10 PM Jan Tojnar <notifications@github.com> wrote:

> Could we name it _internalLevenshtein, or require the user to call it as _internalLevenshtein
> {__acceptThisFunctionIsInternalAndCanBeRemovedAtAnyTime = true; } a b to
> rid us of such support requirements?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-706094580>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAYB5ZUBXBLCABR2NRA6FFDSJ3ORRANCNFSM4KTNQRHQ>
> .
>
