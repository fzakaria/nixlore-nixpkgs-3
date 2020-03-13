From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: '-fno-strict-overflow'-warnings litter certain builds on darwin
Date: Fri, 13 Mar 2020 08:15:53 +0000
Message-ID: <39687.c598602837@nixpkgs.nixlore.dev>
In-Reply-To: <39687@nixpkgs.nixlore.dev>
References: <39687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39687#issuecomment-598602837
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is breaking packages that use `-Werror`.  What's the solution supposed to be?
