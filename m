From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mupdf: 1.8 -> 1.9
Date: Sun, 12 Jun 2016 03:48:28 +0000
Message-ID: <16160.c225408454@nixpkgs.nixlore.dev>
In-Reply-To: <16160@nixpkgs.nixlore.dev>
References: <16160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16160#issuecomment-225408454
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two main changes I would like feedback on
- The `my_soname_js_none` so file does not get created currently. So I have removed the logic for it.
- The shared library version was `1.3` which did not seem to be synced to the version of `mupdf`. I have set it to the version of `mupdf`.
