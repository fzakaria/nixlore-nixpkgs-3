From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msmtp: support passwordeval without final '\n'
Date: Wed, 22 Aug 2018 05:34:00 +0000
Message-ID: <45438.c414916895@nixpkgs.nixlore.dev>
In-Reply-To: <45438@nixpkgs.nixlore.dev>
References: <45438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45438#issuecomment-414916895
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji The patch retains backwards compatibility so old commands should keep working fine.

On August 21, 2018 11:41:16 PM GMT+03:00, xeji <notifications@github.com> wrote:
>Would this patch break existing configs because they still print a `\n`
>after the password?
>
>--
>You are receiving this because you authored the thread.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/45438#issuecomment-414814739

--
Sent from my Android device with K-9 Mail. Please excuse my brevity.
