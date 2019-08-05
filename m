From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitkraken: 6.0.0 -> 6.0.1
Date: Mon, 05 Aug 2019 10:59:46 +0000
Message-ID: <65924.c518188715@nixpkgs.nixlore.dev>
In-Reply-To: <65924@nixpkgs.nixlore.dev>
References: <65924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65924#issuecomment-518188715
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Package builds but won't start up (stuck at spinning squid animation window)
> Sadly no log files ore suspicious errors were written..

Encountered this when trying to bump it and I have no clue what's going on 😵
ldd shows nothing obvious missing, and strace isn't very telling.
