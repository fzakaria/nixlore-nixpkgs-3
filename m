From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: unset GDK_PIXBUF_MODULE_FILE
Date: Wed, 30 Dec 2026 22:54:53 +0000
Message-ID: <609586.c8237234099@nixpkgs.nixlore.dev>
In-Reply-To: <609586@nixpkgs.nixlore.dev>
References: <609586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609586#issuecomment-8237234099
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know, I'm not knowledgeable enough about GDK/Steam internals. I just noticed that unsetting that variable fixed the issue.
