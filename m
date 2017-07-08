From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_6: Fix darwin (sierra) compile, backport systime syscall fix
Date: Sat, 08 Jul 2017 16:44:19 +0000
Message-ID: <27230.c313867101@nixpkgs.nixlore.dev>
In-Reply-To: <27230@nixpkgs.nixlore.dev>
References: <27230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27230#issuecomment-313867101
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, I hated this bug enough to file an issue with Go asking them to stop writing their own syscall wrappers 😄 I don't use Go 1.6 anymore, but this looks good, thanks!
