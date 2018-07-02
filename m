From: "bbarkerro" <bbarkerro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: add checkPhase
Date: Mon, 02 Jul 2018 21:10:03 +0000
Message-ID: <42374.c401937373@nixpkgs.nixlore.dev>
In-Reply-To: <42374@nixpkgs.nixlore.dev>
References: <42374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42374#issuecomment-401937373
X-GitHub-Login: bbarkerro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does one run tests that require the suid bit set, then? I wonder if
there is a precedent.

On Mon, Jul 2, 2018, 4:36 PM Jan Tojnar <notifications@github.com> wrote:

> I do not think builders should ever run sudo. Not even sure what would the
> expected behaviour be.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/42374#issuecomment-401926665>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AgI-Cwt_yUIUGQytSGNhv7nW2MTS6jB9ks5uCoRMgaJpZM4Uz17H>
> .
>
