From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ptask: remove usage of nonexistent function is_error
Date: Wed, 15 Aug 2018 09:53:32 +0000
Message-ID: <45051.c413149657@nixpkgs.nixlore.dev>
In-Reply-To: <45051@nixpkgs.nixlore.dev>
References: <45051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45051#issuecomment-413149657
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we could just remove the `--as-needed` flag to the call to clang on darwin? Maybe it works. But I don't have an mac to test it.
