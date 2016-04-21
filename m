From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-push fails on Darwin when build-use-chroot = true
Date: Thu, 21 Apr 2016 18:18:07 +0000
Message-ID: <10853.c213045735@nixpkgs.nixlore.dev>
In-Reply-To: <10853@nixpkgs.nixlore.dev>
References: <10853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10853#issuecomment-213045735
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dhess is there an issue filed for that? I fixed a bug in the stdenv a few days ago and it seemed to work fine after I fixed it. I haven't had much time for nixing recently so I'm not actively monitoring whether something passes or fails, but if someone highlights me in a bug that breaks the entire platform, I'll generally make some time to look into it.
