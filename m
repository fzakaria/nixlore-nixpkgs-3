From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel-common: Add ZBUD
Date: Fri, 16 Sep 2016 15:33:20 +0000
Message-ID: <18661.c247632003@nixpkgs.nixlore.dev>
In-Reply-To: <18661@nixpkgs.nixlore.dev>
References: <18661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18661#issuecomment-247632003
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built 3.10, 3.12, 3.18 and 4.7. They all seem to build correctly now.

`ZSMALLOC` does not like being a module before 3.18
