From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: update 2.10.2 -> 2.11.1
Date: Sun, 19 Oct 2014 13:05:46 +0000
Message-ID: <4410.c59649210@nixpkgs.nixlore.dev>
In-Reply-To: <4410@nixpkgs.nixlore.dev>
References: <4410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4410#issuecomment-59649210
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a default one font, just to make sure on any case (especially
non-nixos) one does not see squares. Also the fact that fontconfig accepts
`--with-default-fonts` seems a sign that depending on a specific font is
not something strange.

Are you suggesting using propagatedUserEnvPkg?

On Sun, Oct 19, 2014 at 2:58 PM, Eelco Dolstra notifications@github.com
wrote:

> Hm, making fontconfig depend on specific fonts seems very strange to me.
> Is that really necessary? Surely fonts are runtime configuration, not build
> time dependencies.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4410#issuecomment-59649029.

## 

www.debian.org - The Universal Operating System
