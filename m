From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mono: drop minor versions and upgrade to 5.16.0.220
Date: Sun, 23 Dec 2018 17:42:31 +0000
Message-ID: <52712.c449652731@nixpkgs.nixlore.dev>
In-Reply-To: <52712@nixpkgs.nixlore.dev>
References: <52712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52712#issuecomment-449652731
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Dec 23, 2018 at 09:28:05AM -0800, jraygauthier wrote:

> > Cc @jraygauthier who pointed pythonnet to refer to Mono 4.6 (was there a reason?).
> 
> none other than it respected the constraint mentioned as comment. I should definitely have pointed it to `mono4` as you did.
> 

Actually all packages using concrete versions of mono should be reviewed,
and probably upgraded/checked on compatibility to recent ones.
