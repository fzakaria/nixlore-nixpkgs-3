From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A mutable user described in 'configuration.nix' gets locked out if an older generation is booted once
Date: Fri, 30 Mar 2018 17:39:56 +0000
Message-ID: <38132.c377579088@nixpkgs.nixlore.dev>
In-Reply-To: <38132@nixpkgs.nixlore.dev>
References: <38132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38132#issuecomment-377579088
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An additional detail: if, after rebooting into the previous generation, i recreate the user with the same password, then, after rebooting back into the latest generation, the user password is preserved.
