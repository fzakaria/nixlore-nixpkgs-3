From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Application launcher menu is not updated
Date: Fri, 05 Jan 2018 08:56:42 +0000
Message-ID: <20776.c355503874@nixpkgs.nixlore.dev>
In-Reply-To: <20776@nixpkgs.nixlore.dev>
References: <20776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20776#issuecomment-355503874
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I also have the same problem, I just removed `xdg-desktop-menu-dummy.menu` and `kbuildsyscoca5` works again. But we should find out what created this dummy file.
