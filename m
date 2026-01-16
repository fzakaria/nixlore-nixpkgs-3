From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tiny Mouse Cursor in with HiDPI screen in clion/intellij/...
Date: Fri, 16 Jan 2026 12:36:44 +0000
Message-ID: <45942.c3759843596@nixpkgs.nixlore.dev>
In-Reply-To: <45942@nixpkgs.nixlore.dev>
References: <45942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45942#issuecomment-3759843596
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm `-Dawt.toolkit.name=WLToolkit` fixed it for me too on multiple HiDPI screens. Hower all fonts look really bad now, like anti-aliasing isn't working or something like that. I rather take the small ugly cursor than all text being really annoying to read.
