From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activation-script: add libc to path to provide nscd when needed
Date: Wed, 31 Oct 2018 16:09:21 +0000
Message-ID: <49513.c434747873@nixpkgs.nixlore.dev>
In-Reply-To: <49513@nixpkgs.nixlore.dev>
References: <49513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49513#issuecomment-434747873
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update-users-groups.pl invokes it, `system("nscd --invalidate group");`
and similarly for `passwd` instead of `group`.

On Wed, 31 Oct 2018 08:58:42 -0700, Matthew Bauer <notifications@github.com> wrote:
> Oops my bad! Why does it need nscd?
>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/49513#issuecomment-434740431Non-text part: text/html
