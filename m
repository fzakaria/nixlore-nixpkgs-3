From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql 11.1 -> 11.2 changes storage dir, breaks applications
Date: Thu, 21 Feb 2019 10:06:45 +0000
Message-ID: <56134.c465939674@nixpkgs.nixlore.dev>
In-Reply-To: <56134@nixpkgs.nixlore.dev>
References: <56134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56134#issuecomment-465939674
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a quickfix I have added my own postgresql_11_1 package in my system configuration.
https://git.pbb.lc/petabyteboy/nixfiles/commit/a65a55983762941a1aae896d59021766a73cd164
After downgrading, everything works as expected again.
