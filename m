From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option doesn't handle missing attributes
Date: Wed, 10 Oct 2018 09:30:38 +0000
Message-ID: <48060.c428503925@nixpkgs.nixlore.dev>
In-Reply-To: <48060@nixpkgs.nixlore.dev>
References: <48060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48060#issuecomment-428503925
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, IIRC `nixos-option` had several issues in handling several cases in the module system which lead to unexpected abortions or outputs.

Let's see if I memorize enough details about the script to properly fix it :)
