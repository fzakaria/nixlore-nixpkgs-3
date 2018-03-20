From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cvs login on HighSierra gives Illegal instruction: 4
Date: Tue, 20 Mar 2018 05:38:14 +0000
Message-ID: <36532.c374482125@nixpkgs.nixlore.dev>
In-Reply-To: <36532@nixpkgs.nixlore.dev>
References: <36532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36532#issuecomment-374482125
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so somehow the compiler generated illegal instructions. It could be either
a compiler bug, or
some manual assembly code that got incorrectly included, maybe due to some
flag.

That's all I have :)

On Tue, Mar 20, 2018, 6:31 AM badi, <notifications@github.com> wrote:

> I get the same for cvs with lldb
>
>     frame #0: 0x00007fff7caa6a0b libsystem_c.dylib`__vfprintf + 16437
>
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/36532#issuecomment-374481125>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AADWlmWB_eFyeEEmLGDi1CS3QaG2VcyQks5tgJQfgaJpZM4Si5_k>
> .
>
