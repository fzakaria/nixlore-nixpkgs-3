From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Define what unfree means
Date: Sun, 24 Jun 2018 11:43:26 +0000
Message-ID: <18557.c399750319@nixpkgs.nixlore.dev>
In-Reply-To: <18557@nixpkgs.nixlore.dev>
References: <18557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18557#issuecomment-399750319
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfree is every license in https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix that has the field `free = false`.
