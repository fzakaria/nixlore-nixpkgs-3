From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nilfs-utils: nilfs_cleanerd not running due to 'error while loading shared libraries: libnilfs.so.0
Date: Thu, 01 Sep 2016 20:47:36 +0000
Message-ID: <18169.c244207309@nixpkgs.nixlore.dev>
In-Reply-To: <18169@nixpkgs.nixlore.dev>
References: <18169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18169#issuecomment-244207309
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually solved it myself last night. :)

I think it is a bit strange that no one else has came across this 
problem before.

Thanks,

Mikael

2016-09-01 00:51 skrev Tuomas Tynkkynen:

> Should be fixed by 8fe9305 [1].
> 
> ## 
> 
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub [2], or mute the
> thread [3].
> 
>   *
> 
> ## Links:
> 
> [1]
> https://github.com/NixOS/nixpkgs/commit/8fe93051f66b548e184455798388c77672a38608
> [2] 
> https://github.com/NixOS/nixpkgs/issues/18169#issuecomment-243926709
> [3]
> https://github.com/notifications/unsubscribe-auth/ABJWaG7yQ19ZKqKJRk7BnaKha8Dq0go_ks5qlgVwgaJpZM4Jx-Ln
