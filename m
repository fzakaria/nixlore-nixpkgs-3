From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wkhtmltopdf: fix ssl bug
Date: Mon, 16 May 2016 23:24:17 +0000
Message-ID: <15443.c219577717@nixpkgs.nixlore.dev>
In-Reply-To: <15443@nixpkgs.nixlore.dev>
References: <15443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15443#issuecomment-219577717
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz it's overriding the `-openssl-linked` argument at the top, so removing it seems to fix things.
