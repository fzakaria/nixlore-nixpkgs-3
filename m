From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel-common: Add ZBUD
Date: Fri, 16 Sep 2016 13:34:40 +0000
Message-ID: <18661.c247601795@nixpkgs.nixlore.dev>
In-Reply-To: <18661@nixpkgs.nixlore.dev>
References: <18661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18661#issuecomment-247601795
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I've approved this prematurely because we need to test one more thing -- can you try to build `linux_3_10` to see if it's okay? Maybe we need to make `ZBUD = ?y` or something.
