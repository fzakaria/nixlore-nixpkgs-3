From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: fix cross build on mingw by using autoconf patch
Date: Tue, 17 Nov 2015 16:47:49 +0000
Message-ID: <10820.c157427840@nixpkgs.nixlore.dev>
In-Reply-To: <10820@nixpkgs.nixlore.dev>
References: <10820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10820#issuecomment-157427840
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: The official upstream of the patch is SUSE:

http://ftp.suse.com/pub/people/sbrabec/bzip2/for_downstream/

Other sources are:

https://github.com/niXman/mingw-builds/blob/master/patches/bzip2/bzip2-1.0.6-autoconfiscated.patch 
http://pkgs.fedoraproject.org/cgit/mingw-bzip2.git/plain/bzip2-1.0.5-autoconfiscated.patch

Let me know what you prefer and I can try to integrate it.
