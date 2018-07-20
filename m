From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS root pool import in initrd slow - 2 min 25 secs
Date: Fri, 20 Jul 2018 19:09:52 +0000
Message-ID: <43797.c406699887@nixpkgs.nixlore.dev>
In-Reply-To: <43797@nixpkgs.nixlore.dev>
References: <43797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43797#issuecomment-406699887
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nagisa: When I directly drop to boot shell and import it manually there is no such delay. Also, it worked normal on 4.15 kernel - but I'll try it.
