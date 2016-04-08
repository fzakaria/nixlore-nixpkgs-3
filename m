From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_grsec.kernelHeaders: fix build
Date: Fri, 08 Apr 2016 11:42:41 +0000
Message-ID: <14530.c207395851@nixpkgs.nixlore.dev>
In-Reply-To: <14530@nixpkgs.nixlore.dev>
References: <14530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14530#issuecomment-207395851
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heh, maybe not. Can you remove the conditionals and verify it doesn't cause a mass-rebuild (due to changing the linux headers that glibc depends on, IIRC those are built separately but I'm not certain)? If it does, can you reopen against staging?
