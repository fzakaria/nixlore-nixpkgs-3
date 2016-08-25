From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: add toposort, nixos: use toposort for fileSystems to properly support bind and move mounts
Date: Thu, 25 Aug 2016 07:02:13 +0000
Message-ID: <11484.c242298185@nixpkgs.nixlore.dev>
In-Reply-To: <11484@nixpkgs.nixlore.dev>
References: <11484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11484#issuecomment-242298185
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fun fact while rebasing: 3d16af7 sorts fileSystems for completely irrelevant reasons so that "/" gets to be the first one.

What makes you think the reasons are irrelevant?
