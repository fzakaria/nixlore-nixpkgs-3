From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk11: split gnome3 and gnome2 deps
Date: Mon, 12 Apr 2021 11:58:35 +0000
Message-ID: <73407.c817749869@nixpkgs.nixlore.dev>
In-Reply-To: <73407@nixpkgs.nixlore.dev>
References: <73407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73407#issuecomment-817749869
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main motivation for this change was to workaround a crash in Bisq software. Nowadays Bisq is working nice with vanilla `openjdk11` as in latest nixpkgs commit.

So I close this PR because have big implications and require in-depth java knowledge.
