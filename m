From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfortran/gcc: simplify & clean up on Darwin
Date: Tue, 21 Mar 2017 22:04:58 +0000
Message-ID: <24152.c288234025@nixpkgs.nixlore.dev>
In-Reply-To: <24152@nixpkgs.nixlore.dev>
References: <24152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24152#issuecomment-288234025
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, I'll take a look a bit later, thanks
On Tue, Mar 21, 2017 at 18:01 vbgl <notifications@github.com> wrote:

> Now csdp fails to build. This might be related to the changes in this PR.
>
> clang -O3 -ansi -Wall -DNOSHORTS -DUSEGETTIME -I../include  csdp.o -L../lib -lsdp -llapack -lblas -lgfortran -lm -o csdp
> clang-3.7: warning: argument unused during compilation: '-ansi'
> ld: library not found for -lgfortran
>
> —
> You are receiving this because you modified the open/close state.
>
>
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/24152#issuecomment-288233256>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAAKP6JO8tBPCbzvq3uoO8kMmyl7SI5Hks5roEjXgaJpZM4MjW0s>
> .
>
