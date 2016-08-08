From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build system with `boot.plymouth.enable = true`
Date: Mon, 08 Aug 2016 14:03:27 +0000
Message-ID: <17513.c238247742@nixpkgs.nixlore.dev>
In-Reply-To: <17513@nixpkgs.nixlore.dev>
References: <17513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17513#issuecomment-238247742
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's try some good old `echo` debugging: apply https://gist.github.com/abbradar/f741717fd650bc9e86219e089bd3a4e8 and check what happens.

EDIT: A better idea which occurred to me only now would be to add `set -x`.
