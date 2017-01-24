From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bye bye MD5
Date: Tue, 24 Jan 2017 18:59:31 +0000
Message-ID: <22101.c274901103@nixpkgs.nixlore.dev>
In-Reply-To: <22101@nixpkgs.nixlore.dev>
References: <22101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22101#issuecomment-274901103
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra was saying that it might be nice to leave md5 in Nix itself to be
able to evaluate old nixpkgs. I'd prefer to hide it behind an opt-in flag
but don't feel too strongly about it.
On Tue, Jan 24, 2017 at 13:57 Aneesh Agrawal <notifications@github.com>
wrote:

> I'd say we assert on MD5 without an escape hatch and add it to the 17.03
> release notes; if someone really wants to use MD5 they can patch nixpkgs
> themselves.
>
> I also think it's be nice to remove MD5 from Nix itself.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/22101#issuecomment-274900595>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAAKPyik1R9Ku3M11ibEWB8j_I53FN65ks5rVkmmgaJpZM4LshY8>
> .
>
