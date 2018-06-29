From: "andreabedini" <andreabedini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell's lib/links causes conflicts on Darwin
Date: Fri, 29 Jun 2018 14:07:17 +0000
Message-ID: <41069.c401365023@nixpkgs.nixlore.dev>
In-Reply-To: <41069@nixpkgs.nixlore.dev>
References: <41069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41069#issuecomment-401365023
X-GitHub-Login: andreabedini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would use `haskell.lib.justStaticExecutables` here, my 2c
