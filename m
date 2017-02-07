From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Sile: Init at 0.9.4
Date: Tue, 07 Feb 2017 20:33:47 +0000
Message-ID: <22525.c278131185@nixpkgs.nixlore.dev>
In-Reply-To: <22525@nixpkgs.nixlore.dev>
References: <22525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22525#issuecomment-278131185
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a patch to make it build on darwin: [sile.patch](https://github.com/NixOS/nixpkgs/files/758914/sile.patch.txt)

Usually, we prefer released version. What’s wrong with `0.9.4`?

IIRC, `fetchgit` enables you to automatically fetch submodules, without the need to explicitly mention URL, revision and hash.
