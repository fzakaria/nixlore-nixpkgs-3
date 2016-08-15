From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add NixOS modules search logic into libkmod
Date: Mon, 15 Aug 2016 10:03:02 +0000
Message-ID: <17738.c239768893@nixpkgs.nixlore.dev>
In-Reply-To: <17738@nixpkgs.nixlore.dev>
References: <17738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17738#issuecomment-239768893
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a colon-separated `MODULE_DIRS` might be better here, and set the defaults in NixOS instead of nixpkgs. That might even be acceptable upstream eventually.
