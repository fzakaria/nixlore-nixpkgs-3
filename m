From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox missing Narrate feature
Date: Tue, 04 Jan 2022 12:10:32 +0000
Message-ID: <78880.c1004755415@nixpkgs.nixlore.dev>
In-Reply-To: <78880@nixpkgs.nixlore.dev>
References: <78880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78880#issuecomment-1004755415
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, they changed the default:

https://github.com/brailcom/speechd/commit/74be3bf84e74f27a3c601c1c9628922fe9ec404e

which broke our replacement:

https://github.com/NixOS/nixpkgs/blob/d61332c196f5f586876df166e58af7ce975fda4b/pkgs/development/libraries/speechd/default.nix#L111
