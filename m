From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: make it possible to disable the python setup-hook
Date: Sun, 28 Apr 2019 07:21:34 +0000
Message-ID: <56907.c487352679@nixpkgs.nixlore.dev>
In-Reply-To: <56907@nixpkgs.nixlore.dev>
References: <56907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56907#issuecomment-487352679
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, thanks. Even when we fix Python applications so their modules don't get picked up, the hook could still pick up modules from other packages which may not always be intended.
