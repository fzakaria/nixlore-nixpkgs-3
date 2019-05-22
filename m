From: "sixears" <sixears@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unison fails t build, citing 'Unbound value Gpointer.region_of_string' (nixOs 19.03)
Date: Wed, 22 May 2019 08:30:07 +0000
Message-ID: <61867.c494706723@nixpkgs.nixlore.dev>
In-Reply-To: <61867@nixpkgs.nixlore.dev>
References: <61867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61867#issuecomment-494706723
X-GitHub-Login: sixears
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, I tested with lilyball's fix (commit 1931086) from [#61505](https://github.com/NixOS/nixpkgs/issues/61505); I get the same result.
