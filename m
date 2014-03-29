From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webkit: update to 2.4.0, add gtk2 version
Date: Sat, 29 Mar 2014 02:29:40 +0000
Message-ID: <2044.c38984458@nixpkgs.nixlore.dev>
In-Reply-To: <2044@nixpkgs.nixlore.dev>
References: <2044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2044#issuecomment-38984458
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm kind of sure build will success.
So once merged, most work will be  modify the packages which depend on `webkit_gtk2` to `webkitgtk2`, and then remove `webkit` and `webkit_gtk2`.
