From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jetbrains editors SIGABRTing on master
Date: Fri, 29 Mar 2019 00:22:42 +0000
Message-ID: <52302.c477818365@nixpkgs.nixlore.dev>
In-Reply-To: <52302@nixpkgs.nixlore.dev>
References: <52302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52302#issuecomment-477818365
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`unset GDK_PIXBUF_MODULE_FILE` before starting the IDE works around the problem. This is pretty much the same bug as #54278
