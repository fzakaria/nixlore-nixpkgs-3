From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgee_0_{6,8}: get rid of legacy libgee
Date: Thu, 19 Jul 2018 19:28:26 +0000
Message-ID: <35910.c406388091@nixpkgs.nixlore.dev>
In-Reply-To: <35910@nixpkgs.nixlore.dev>
References: <35910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35910#issuecomment-406388091
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `gnome-encfs-manager`:
```
error: Package `gee-0.8' not found in specified Vala API directories or GObject-Introspection GIR directories
```
