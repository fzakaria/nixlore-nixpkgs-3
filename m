From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnat: init at 9
Date: Tue, 03 Sep 2019 15:39:15 +0000
Message-ID: <62314.c527515007@nixpkgs.nixlore.dev>
In-Reply-To: <62314@nixpkgs.nixlore.dev>
References: <62314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62314#issuecomment-527515007
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the output with `NIX_DEBUG = 9;`, `ld` gets called with the `crt1.o` and `crti.o` arguments without a leading path or flag, I don't know if that's normal.
