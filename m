From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install google-fonts: hash mismatch
Date: Wed, 09 Nov 2016 18:44:11 +0000
Message-ID: <20282.c259491685@nixpkgs.nixlore.dev>
In-Reply-To: <20282@nixpkgs.nixlore.dev>
References: <20282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20282#issuecomment-259491685
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The danger of making a derivation into a fixed-output derivation like that is that if any of the inputs change their behavior slightly, the FO derivation breaks.
