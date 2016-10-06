From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cassandra: add procps dep only on linux
Date: Thu, 06 Oct 2016 15:13:39 +0000
Message-ID: <19299.c251993315@nixpkgs.nixlore.dev>
In-Reply-To: <19299@nixpkgs.nixlore.dev>
References: <19299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19299#issuecomment-251993315
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't test OS X... but what about updating `meta.platforms` to `platforms.unix` if it does work?
