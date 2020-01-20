From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: More sensible /run/keys behavior in NixOS
Date: Mon, 20 Jan 2020 23:45:14 +0000
Message-ID: <42344.c576462236@nixpkgs.nixlore.dev>
In-Reply-To: <42344@nixpkgs.nixlore.dev>
References: <42344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42344#issuecomment-576462236
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, enabling sshd in initrd, unlock the root volume by having nixops send over the keys.
