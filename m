From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't force-break SSL applications in shells
Date: Mon, 23 May 2016 18:09:28 +0000
Message-ID: <15571.c221049690@nixpkgs.nixlore.dev>
In-Reply-To: <15571@nixpkgs.nixlore.dev>
References: <15571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15571#issuecomment-221049690
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fun hack: `if [ -z "$SSL_CERT_FILE$IN_NIX_SHELL" ]; then`
