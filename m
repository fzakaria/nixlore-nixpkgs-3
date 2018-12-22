From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3: remove runtime-wrapper
Date: Sat, 22 Dec 2018 07:20:02 +0000
Message-ID: <52635.c449551931@nixpkgs.nixlore.dev>
In-Reply-To: <52635@nixpkgs.nixlore.dev>
References: <52635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52635#issuecomment-449551931
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t understand. The current package sets `sys.prefix` to `/nix/store/mgakb5cbh4kf7r5456bn5a61jiy66lpw-pypy3-6.0.0/pypy3-c`—is there something wrong with that? What exactly is an in-tree build and which of your changes is responsible for altering that configuration?
