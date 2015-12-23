From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor pam-u2f: add keysPath, verbose, fix docs about u2f_keys path
Date: Wed, 23 Dec 2015 14:05:27 +0000
Message-ID: <11886.c166902286@nixpkgs.nixlore.dev>
In-Reply-To: <11886@nixpkgs.nixlore.dev>
References: <11886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11886#issuecomment-166902286
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spinus as far as I can tell, you have two copies of all the U2F options, first in the `let` block, and then in the final returned attrset. They have identical (as far as I can eyeball) documentation, types, and names.
