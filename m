From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapQtAppsHook: use `patchelf --print-interpreter` instead of `isELFExec`
Date: Thu, 12 Sep 2019 13:25:53 +0000
Message-ID: <68513.c530824550@nixpkgs.nixlore.dev>
In-Reply-To: <68513@nixpkgs.nixlore.dev>
References: <68513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68513#issuecomment-530824550
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this a bugfix that needs backporting to 19.09?

`isELFExec` is used in 19.09 so the aforementioned applications are not wrapped in the release.
