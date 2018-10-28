From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tmux: fix tmux sha256 hash
Date: Sun, 28 Oct 2018 10:10:46 +0000
Message-ID: <49327.c433691873@nixpkgs.nixlore.dev>
In-Reply-To: <49327@nixpkgs.nixlore.dev>
References: <49327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49327#issuecomment-433691873
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, did they move tags again?  a6dc11e81e2cf26c  That seems a bad practice.  For this expression we could use hashes instead of tag names to specify the revision to download, but that would be relatively ugly.
