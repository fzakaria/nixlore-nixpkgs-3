From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] glibc: 2.30 -> 2.31
Date: Thu, 23 Apr 2020 19:36:46 +0000
Message-ID: <79391.c618618373@nixpkgs.nixlore.dev>
In-Reply-To: <79391@nixpkgs.nixlore.dev>
References: <79391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79391#issuecomment-618618373
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't run any jobs on Hydra now. We have mass rebuilds due to
openssl on all branches.

On Thu, 23 Apr 2020, 20:42 Maximilian Bosch, <notifications@github.com>
wrote:

> Just rebased onto latest staging, eval on Hydra is running now.
> Also could remove the GCC fix for gcc9 since 9.3.0 is working fine with
> glibc-2.31.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/79391#issuecomment-618582846>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAQHZ34NSTO3IY73N3BILQ3ROCD2VANCNFSM4KREJ2ZQ>
> .
>
