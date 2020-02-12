From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot: fix keymgr permissions
Date: Wed, 12 Feb 2020 16:15:55 +0000
Message-ID: <79928.c585284445@nixpkgs.nixlore.dev>
In-Reply-To: <79928@nixpkgs.nixlore.dev>
References: <79928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79928#issuecomment-585284445
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given all these problems I think it might be better not using `DynamicUser` at all for `knot`. cc @mweinelt @vcunat
