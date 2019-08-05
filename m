From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.asyncssh: 1.17.0 -> 1.17.1
Date: Mon, 05 Aug 2019 10:28:57 +0000
Message-ID: <66028.c518179886@nixpkgs.nixlore.dev>
In-Reply-To: <66028@nixpkgs.nixlore.dev>
References: <66028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66028#issuecomment-518179886
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is broken on darwin because of `gssapi` failing to build.
