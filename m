From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs as a service: set EDITOR in tty and set VISUAL
Date: Mon, 05 Feb 2018 22:20:51 +0000
Message-ID: <34467.c363241148@nixpkgs.nixlore.dev>
In-Reply-To: <34467@nixpkgs.nixlore.dev>
References: <34467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34467#issuecomment-363241148
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl your reply reads somewhat glib to me. The issue was already resolved further up in the thread.
If you believe the distinction is pointless on modern systems then please just say so.

If there are official guidelines on the usage of `VISUAL` and `EDITOR` I would love to find out.
Would doing "the right thing" actually cause breakage? Afaik most tools check `VISUAL` before `EDITOR`.
