From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xournalpp / xournal++ crashes at startup
Date: Mon, 10 Feb 2020 12:02:40 +0000
Message-ID: <63715.c584090401@nixpkgs.nixlore.dev>
In-Reply-To: <63715@nixpkgs.nixlore.dev>
References: <63715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63715#issuecomment-584090401
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why isn't

> Unconditionally wrap xournalpp with some icon theme; I'm not sure how this interacts with allowing users to still customize things themselves.

The obvious solution? It is still possible to set another icon theme locally (if using `.gtkrc` and pendants), provided it is also installed to the regarding environment?
