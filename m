From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nilfs-utils: nilfs_cleanerd not running due to 'error while loading shared libraries: libnilfs.so.0
Date: Thu, 01 Sep 2016 21:18:37 +0000
Message-ID: <18169.c244215766@nixpkgs.nixlore.dev>
In-Reply-To: <18169@nixpkgs.nixlore.dev>
References: <18169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18169#issuecomment-244215766
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realize that my title with "nilfs_cleanerd not running" was a bit ambiguous. The thing is, I am now able to start nilfs_cleanerd and do not get any library dependency problems. However, it still does not start at boot. Should I open a new issue for it or should it be solved as part of this issue?
