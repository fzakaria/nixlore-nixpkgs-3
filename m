From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox missing Narrate feature
Date: Tue, 04 Jan 2022 12:08:24 +0000
Message-ID: <78880.c1004753947@nixpkgs.nixlore.dev>
In-Reply-To: <78880@nixpkgs.nixlore.dev>
References: <78880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78880#issuecomment-1004753947
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like it defaults to flite even though it should default to espeak-ng:

https://github.com/NixOS/nixpkgs/blob/d61332c196f5f586876df166e58af7ce975fda4b/pkgs/development/libraries/speechd/default.nix#L31-L34

Something is indeed fishy.
