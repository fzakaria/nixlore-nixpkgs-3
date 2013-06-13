From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add sup expression
Date: Thu, 13 Jun 2013 04:03:42 +0000
Message-ID: <610.c19370942@nixpkgs.nixlore.dev>
In-Reply-To: <610@nixpkgs.nixlore.dev>
References: <610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610#issuecomment-19370942
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I quite don't see why you (need to) change gnupg?
- Please change the name "gpgme-_". Now when user does "nix-env -i gpgme", he gets non-deterministic choice between library and binding, AFAIK. Perhaps it should be "gpgme-ruby-_", but I'm not sure, maybe there's some other naming custom.
