From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] udisks 2.1.6 -> 2.7.6
Date: Mon, 11 Jun 2018 12:13:05 +0000
Message-ID: <41723.c396222423@nixpkgs.nixlore.dev>
In-Reply-To: <41723@nixpkgs.nixlore.dev>
References: <41723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41723#issuecomment-396222423
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji udiskie requires `asciidoc-full` to build docs, which enables java, which is unfree on aarch64.
Depending on how docs look like, we might want to use a non-java override for the asciidoc dependency, or not build docs for aarch64, but that's something for another PR :-)
