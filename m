From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Further improve `mutableUsers = true`
Date: Mon, 10 Feb 2014 11:02:46 +0000
Message-ID: <1723.c34619544@nixpkgs.nixlore.dev>
In-Reply-To: <1723@nixpkgs.nixlore.dev>
References: <1723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1723#issuecomment-34619544
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do `builtins.hashString "sha256" (builtins.toXML { x = 123; y = 456; })`.
