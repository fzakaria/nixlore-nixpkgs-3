From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing nixos.tests.gnome3 tests block channel update
Date: Sat, 09 Jun 2018 15:10:58 +0000
Message-ID: <41616.c395976712@nixpkgs.nixlore.dev>
In-Reply-To: <41616@nixpkgs.nixlore.dev>
References: <41616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41616#issuecomment-395976712
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like mostly an issue with gnome-keyring. Though the logs look fine.

On Sat, 9 Jun 2018, 11:19 xeji, <notifications@github.com> wrote:

> Done in #41742 <https://github.com/NixOS/nixpkgs/pull/41742>. The channel
> will still be blocked by failing gnome3 packages:
> https://hydra.nixos.org/eval/1462266?filter=gnome3
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/41616#issuecomment-395954271>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AArCY9mmGhK4irxpXMYQRmLrzydwrWnyks5t65M4gaJpZM4Udzbp>
> .
>
