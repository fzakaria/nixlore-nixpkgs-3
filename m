From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: build NixOS/Nixpkgs manuals
Date: Fri, 22 May 2020 12:13:55 +0000
Message-ID: <88488.c632661324@nixpkgs.nixlore.dev>
In-Reply-To: <88488@nixpkgs.nixlore.dev>
References: <88488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88488#issuecomment-632661324
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like it too. I don’t think this is a good idea, because they will fail during mass rebuilds from being too big. We don’t want to train users that red X’s can be ignored.

On Fri, May 22, 2020, at 4:37 AM, Jörg Thalheim wrote:
>

> I also like github workflows for these sort of task more since they don't involve writing Rust and are easier to prototype.

> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub <https://github.com/NixOS/nixpkgs/pull/88488#issuecomment-632572635>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/AAASXLFVZ4WSWUWFLFM2KYTRSY2U3ANCNFSM4NGTPPUA>.
