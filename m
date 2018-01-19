From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akonadi: Fixes build
Date: Fri, 19 Jan 2018 10:36:05 +0000
Message-ID: <34038.c358928657@nixpkgs.nixlore.dev>
In-Reply-To: <34038@nixpkgs.nixlore.dev>
References: <34038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34038#issuecomment-358928657
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this is not the first change that replaces `NIX_CFLAGS_COMPILE` with `CXXFLAGS`, but I have not yet seen an explanation why this is the right change. Since when and why did `NIX_CFLAGS_COMPILE` stop working?
