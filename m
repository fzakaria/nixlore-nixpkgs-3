From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support nested user chrootenv environments
Date: Tue, 28 May 2019 07:57:18 +0000
Message-ID: <61740.c496407259@nixpkgs.nixlore.dev>
In-Reply-To: <61740@nixpkgs.nixlore.dev>
References: <61740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61740#issuecomment-496407259
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, wanted to review this one later as maybe we should just switch.

re allocations: learnt about `g_autofree` and related GCC attributes while working in this, was pleasantly surprised.

On May 28, 2019 10:54:20 AM GMT+03:00, Yegor Timoshenko <notifications@github.com> wrote:
>Also see https://github.com/NixOS/nixpkgs/pull/55973, which replaces
>chrootenv entirely with bubblewrap.
>
>--
>You are receiving this because you authored the thread.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/61740#issuecomment-496406308

--
Nikolay.
