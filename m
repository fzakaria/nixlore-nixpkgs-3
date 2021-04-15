From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.03: ntpd fails to shutdown properly
Date: Thu, 15 Apr 2021 16:01:24 +0000
Message-ID: <38627.c820545091@nixpkgs.nixlore.dev>
In-Reply-To: <38627@nixpkgs.nixlore.dev>
References: <38627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38627#issuecomment-820545091
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's anything like the last problem, this is due to a seccomp failure (perhaps glibc internals changed, necessitating a change of filter logic once again...)

Can one of you please open a new issue so we can track this in 20.09 and CC me? Thanks
