From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG error: No pinentry
Date: Thu, 13 Feb 2020 22:50:20 +0000
Message-ID: <72597.c586010977@nixpkgs.nixlore.dev>
In-Reply-To: <72597@nixpkgs.nixlore.dev>
References: <72597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72597#issuecomment-586010977
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj I am pretty sure I started writing to a gnupg-dev when this issue was opened about how they expect us to set `GNUPG_HOME` if we want to make gpg “XDG compliant” (which will only barely work because gnupg home directory conflates data and config), making us choose between clean home directory and socket activation. Unfortunately, I never got time to finish it and now I cannot even find the draft. I still have some relevant browser tabs open if someone is interested:

'basedir' in gnupg-devel - MARC
https://marc.info/?l=gnupg-devel&w=2&r=1&s=basedir&q=b

'Re: Should I mark/announce GNOME as incompatible with gpg2 for now?' - MARC
https://marc.info/?l=gnupg-devel&m=140960457124694&w=2

'Re: start gpg-agent with systemd' - MARC
https://marc.info/?l=gnupg-devel&m=135058727717961&w=2

'Re: Bug#882736: [pkg-gnupg-maint] Bug#882736: gpg-agent: does not always use same socketdir' - MARC
https://marc.info/?l=gnupg-devel&m=151181177731068

Bug#882736: [pkg-gnupg-maint] Bug#882736: gpg-agent: does not always use same socketdir
https://lists.gnupg.org/pipermail/gnupg-devel/2017-November/033276.html

#882736 - gpg-agent: does not always use same socketdir - Debian Bug report logs
https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=882736

⚓ T1456 Support XDG basedir specification
https://dev.gnupg.org/T1456

⚓ T1018 Conform to XDG Base Directory Specification
https://dev.gnupg.org/T1018#74740
