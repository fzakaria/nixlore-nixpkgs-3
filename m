From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brogue: fix crash by stackprotector hardening
Date: Sat, 24 Sep 2016 00:11:31 +0000
Message-ID: <18888.c249329914@nixpkgs.nixlore.dev>
In-Reply-To: <18888@nixpkgs.nixlore.dev>
References: <18888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18888#issuecomment-249329914
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package also needed fortify hardening disabled to run correctly. Backported to 16.09.
