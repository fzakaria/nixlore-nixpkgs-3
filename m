From: "yuchangyuan" <yuchangyuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lack of option to customize configration for avahi-daemon service
Date: Mon, 05 Jun 2017 05:07:31 +0000
Message-ID: <24622.c306104138@nixpkgs.nixlore.dev>
In-Reply-To: <24622@nixpkgs.nixlore.dev>
References: <24622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24622#issuecomment-306104138
X-GitHub-Login: yuchangyuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to enable reflector for avahi daemon, so I need to put below content in to `avahi-daemon.conf` which used by avahi-daemon.
<pre>
[REFLECTOR]
enable-reflector=yes
</pre>
