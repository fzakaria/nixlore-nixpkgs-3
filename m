From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: 20180629 -> 20190324
Date: Sun, 24 Mar 2019 21:59:01 +0000
Message-ID: <58215.c476004673@nixpkgs.nixlore.dev>
In-Reply-To: <58215@nixpkgs.nixlore.dev>
References: <58215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58215#issuecomment-476004673
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This likely will need a fix along the lines of the patch on #58224 in order to work w/musl.  I'll ask upstream but if we could avoid breaking in the meantime that'd be great :).
