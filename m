From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brial: 1.2.7 -> 1.2.8
Date: Tue, 17 Mar 2020 14:43:45 +0000
Message-ID: <82766.c600109647@nixpkgs.nixlore.dev>
In-Reply-To: <82766@nixpkgs.nixlore.dev>
References: <82766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82766#issuecomment-600109647
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this update is important for python 3.8 compatibility of pyBrial, which shares the brial `src` and `version` (https://github.com/BRiAl/BRiAl/commit/74d86170).

Edit: Actually this was already included in version 1.2.6.
