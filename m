From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cal --color doesn't show any colours
Date: Mon, 04 Jul 2016 21:39:41 +0000
Message-ID: <15616.c230356801@nixpkgs.nixlore.dev>
In-Reply-To: <15616@nixpkgs.nixlore.dev>
References: <15616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15616#issuecomment-230356801
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming that `cal --color` does not show colors using `xterm-325` on NixOS 16.03. Switching TERM to xterm-color, xterm-256color etc did not help (I can see that `ls --color` works in the same term)
