From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input methods: use GTK3_IM_MODULE_FILE
Date: Fri, 08 Apr 2016 12:04:46 +0000
Message-ID: <14417.c207401138@nixpkgs.nixlore.dev>
In-Reply-To: <14417@nixpkgs.nixlore.dev>
References: <14417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14417#issuecomment-207401138
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or try a different approach?

Another option is reverting a91161aa57f7cfe447a551bafc2d7c6c6bbbe44b partially for `gtkPlugins` [as ttuegel  suggests](https://github.com/NixOS/nixpkgs/issues/14019#issuecomment-201913378) (disclaimer: I'm the author of `gtkPlugins`: #3275), though I'm not against `GTK3_IM_MODULE_FILE`.
