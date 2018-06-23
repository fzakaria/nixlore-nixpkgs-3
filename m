From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Sat, 23 Jun 2018 17:28:07 +0000
Message-ID: <42060.c399695405@nixpkgs.nixlore.dev>
In-Reply-To: <42060@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#issuecomment-399695405
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe next we could add a muslPkgs or something for musl-native builds.

Yeah, I would definitely like a "versatile" solution so that we don't need to do one for each possible permutation. Would ```pkgsLocal.musl64``` be okay? We can also set up convenience aliases for muslPkgs if that's still desired.
