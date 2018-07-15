From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Switch to schedutil governor
Date: Sun, 15 Jul 2018 03:52:54 +0000
Message-ID: <42330.c405065412@nixpkgs.nixlore.dev>
In-Reply-To: <42330@nixpkgs.nixlore.dev>
References: <42330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42330#issuecomment-405065412
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's good to build schedutil (probably as a module, like other governors), [...]

Note: As I understand it now, on recent kernel versions schedutil can no longer be built as a module.
