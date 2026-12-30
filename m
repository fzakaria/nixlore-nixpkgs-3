From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: unset GDK_PIXBUF_MODULE_FILE
Date: Wed, 30 Dec 2026 22:44:06 +0000
Message-ID: <609586.c8236988577@nixpkgs.nixlore.dev>
In-Reply-To: <609586@nixpkgs.nixlore.dev>
References: <609586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609586#issuecomment-8236988577
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we then unset every single possibly breaking environment variable in every single wrapper? What about things that don't have wrappers? It really feels like this is something to be fixed in rofi.
