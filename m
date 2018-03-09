From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libav: remove /bin/sh dependencies
Date: Fri, 09 Mar 2018 07:32:14 +0000
Message-ID: <36583.c371735790@nixpkgs.nixlore.dev>
In-Reply-To: <36583@nixpkgs.nixlore.dev>
References: <36583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36583#issuecomment-371735790
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy Do you know what the motivation behind `/bin/sh` == busybox was? I don't see the advantage of breaking things while even increasing the closure size (we need bash anyway).
