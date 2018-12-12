From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a derefPath function that copies a path to the store
Date: Wed, 12 Dec 2018 17:12:19 +0000
Message-ID: <37730.c446666900@nixpkgs.nixlore.dev>
In-Reply-To: <37730@nixpkgs.nixlore.dev>
References: <37730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37730#issuecomment-446666900
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand the name. "Dereferencing a path" means something like `readFile` to me.

Also this would be better to handle in Nix (maybe as a flag to `builtins.path`?).
