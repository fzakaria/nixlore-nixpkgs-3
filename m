From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: unset GDK_PIXBUF_MODULE_FILE
Date: Wed, 30 Dec 2026 23:06:21 +0000
Message-ID: <609586.c8237494676@nixpkgs.nixlore.dev>
In-Reply-To: <609586@nixpkgs.nixlore.dev>
References: <609586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609586#issuecomment-8237494676
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually can't reproduce it at all here, but it could be an xembed versus SNI thing. Can you run it with `LD_DEBUG=libs` and see if anything complains about `libpixbufloader_*.so`?
