From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: support i386-pc-elf target, make errors prettier
Date: Thu, 22 Nov 2018 15:28:36 +0000
Message-ID: <50562.c441062989@nixpkgs.nixlore.dev>
In-Reply-To: <50562@nixpkgs.nixlore.dev>
References: <50562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50562#issuecomment-441062989
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here a quick idea of what [`isx86_32` implementation looks like](https://github.com/goertzenator/nixpkgs/commit/66754fb4be1e5c6eafe527d8c95a3ba356df8282).

I'm still trying to get all this working, but it seemed salient to share it now.  I'm also working on a RFC for `isx86_32`.
