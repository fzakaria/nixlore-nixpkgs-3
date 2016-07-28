From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It would be nice if fetchpatch had an "invert" parameter
Date: Thu, 28 Jul 2016 20:00:49 +0000
Message-ID: <17350.c236007944@nixpkgs.nixlore.dev>
In-Reply-To: <17350@nixpkgs.nixlore.dev>
References: <17350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17350#issuecomment-236007944
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps it makes more sense as a separate function that takes a path to a patch (like the one returned by `fetchpatch`) and returns another patch derivation.
