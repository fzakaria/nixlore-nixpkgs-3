From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS closure size increase
Date: Sun, 26 Jul 2015 09:04:33 +0000
Message-ID: <8990.c124960609@nixpkgs.nixlore.dev>
In-Reply-To: <8990@nixpkgs.nixlore.dev>
References: <8990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8990#issuecomment-124960609
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough; if someone actually needs it, he can override it for his
video player of choice making build times manageable (disclaimer: I
don't watch BRs by myself and don't know someone who does, so I cannot
assess how common BD-J is). I can't do this till Tuesday, but I don't
mind if you (or someone else) change the `withJava` default earlier.

On 07/26/2015 11:43 AM, Vladimír Čunát wrote:

> - libbluray: I read java support is required
>   https://en.wikipedia.org/wiki/BD-J for BR player compliance. /cc
>   maintainer @abbradar https://github.com/abbradar. Personally, I
>   wouldn't need any BR support by default in players, but having basic
>   support (without java) might be a good compromise.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/8990#issuecomment-124957957.

## 

Nikolay.
