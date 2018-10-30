From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regextester: 0.1.7 -> 1.0.1
Date: Tue, 30 Oct 2018 12:54:51 +0000
Message-ID: <49431.c434289702@nixpkgs.nixlore.dev>
In-Reply-To: <49431@nixpkgs.nixlore.dev>
References: <49431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49431#issuecomment-434289702
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the feedback.
I may not be able to get to this for a week or so (travel),
feel free to make these changes or I'll do so when I get back.

Apologies and thanks again :).

On Tue, 30 Oct 2018 12:34:13 +0000 (UTC), GrahamC of Borg <notifications@github.com> wrote:
>
> Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49431&attempt_id=b7373901-fe9a-4dcc-b5ff-ecf42ddd3fa9)
>
> Attempted: regextester
>
> Partial log (click to expand)

>
> ```
> glibPreFixupPhase
> hicolorPreFixupPhase
> post-installation fixup
> Wrapping program /nix/store/08lnkn8r25m7xgf7j4m96cmrhpll4i7h-regextester-1.0.1/bin/com.github.artemanufrij.regextester
> shrinking RPATHs of ELF executables and libraries in /nix/store/08lnkn8r25m7xgf7j4m96cmrhpll4i7h-regextester-1.0.1
> shrinking /nix/store/08lnkn8r25m7xgf7j4m96cmrhpll4i7h-regextester-1.0.1/bin/.com.github.artemanufrij.regextester-wrapped
> strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
> stripping (with command strip and flags -S) in /nix/store/08lnkn8r25m7xgf7j4m96cmrhpll4i7h-regextester-1.0.1/bin
> patching script interpreter paths in /nix/store/08lnkn8r25m7xgf7j4m96cmrhpll4i7h-regextester-1.0.1
> checking for references to /build in /nix/store/08lnkn8r25m7xgf7j4m96cmrhpll4i7h-regextester-1.0.1...
> ```
>
>
>
>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/49431#issuecomment-434282649Non-text part: text/html
