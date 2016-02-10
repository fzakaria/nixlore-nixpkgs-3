From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pijul is broken in every version - source repo disappeared
Date: Wed, 10 Feb 2016 22:02:16 +0000
Message-ID: <12924.c182600288@nixpkgs.nixlore.dev>
In-Reply-To: <12924@nixpkgs.nixlore.dev>
References: <12924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12924#issuecomment-182600288
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. The darcs repository http://pijul.org shares no patch with the previous one. Not only has the directory structure changed, even the programming language has changed.

We're now using Rust, and we do have a .nix file at the root of our repository. The github mirror has it too: https://github.com/pijul/pijul/blob/master/default.nix
