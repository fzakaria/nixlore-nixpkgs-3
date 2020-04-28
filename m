From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/security/acme: unnecessary lego run when lego renew fails
Date: Tue, 28 Apr 2020 19:55:33 +0000
Message-ID: <86184.c620821250@nixpkgs.nixlore.dev>
In-Reply-To: <86184@nixpkgs.nixlore.dev>
References: <86184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86184#issuecomment-620821250
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can probably fix this by checking for the existence of the cert file. Will add it to the big list of changes needed for the rewrite.
